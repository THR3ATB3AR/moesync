import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:moesync/models/media_item.dart';
import 'package:moesync/services/env.dart';
import 'package:moesync/services/hikka_service.dart';
import 'package:moesync/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    Env.resetForTesting();
  });

  tearDown(Env.resetForTesting);

  Future<StorageService> createStorage() async {
    return StorageService(await SharedPreferences.getInstance());
  }

  Future<void> connect(StorageService storage) async {
    await storage.saveCredentials(
      ServiceType.hikka,
      const ServiceCredentials(
        accessToken: 'test-token',
        username: 'test-user',
        isConnected: true,
      ),
    );
  }

  http.Response jsonResponse(Object body) => http.Response(
    jsonEncode(body),
    200,
    headers: {'content-type': 'application/json'},
  );

  test('builds the Hikka browser authorization URL', () async {
    Env.setForTesting('HIKKA_CLIENT_ID', 'client-reference');
    final service = HikkaService(
      await createStorage(),
      minimumRequestInterval: Duration.zero,
      client: MockClient((_) async {
        fail('Authorization must happen in Hikka in the browser.');
      }),
    );

    final uri = Uri.parse(service.authorizationUrl());

    expect(uri.host, 'hikka.io');
    expect(uri.path, '/oauth');
    expect(uri.queryParameters['reference'], 'client-reference');
    expect(
      uri.queryParameters['scope'],
      contains('read:user-details,read:watchlist,update:watchlist'),
    );
    expect(
      uri.queryParameters['scope'],
      contains('read:readlist,update:readlist'),
    );
  });

  test('completes the authorized token exchange', () async {
    Env.setForTesting('HIKKA_CLIENT_SECRET', 'client-secret');
    final storage = await createStorage();
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      if (request.url.path == '/auth/token') {
        return jsonResponse({
          'secret': 'access-token',
          'created': 1710000000,
          'expiration': 2000000000,
        });
      }
      if (request.url.path == '/user/me') {
        expect(request.headers['auth'], 'access-token');
        return jsonResponse({'reference': 'user-id', 'username': 'hikka-user'});
      }
      return http.Response('not found', 404);
    });
    final service = HikkaService(
      storage,
      client: client,
      minimumRequestInterval: Duration.zero,
    );

    const requestId = '94b8f82a-5b7c-4a56-a21e-f597617f67f4';
    final credentials = await service.completeAuthorization(requestId);

    expect(requests, hasLength(2));
    expect(jsonDecode(requests.first.body)['request_reference'], requestId);
    expect(jsonDecode(requests.first.body)['client_secret'], 'client-secret');
    expect(credentials.accessToken, 'access-token');
    expect(credentials.username, 'hikka-user');
    expect(credentials.userId, 'user-id');
    expect(credentials.isConnected, isTrue);
  });

  test('extracts Hikka request reference from URLs or raw UUIDs', () {
    const requestId = '94b8f82a-5b7c-4a56-a21e-f597617f67f4';

    expect(
      HikkaService.requestReferenceFromRedirect(
        'https://localhost/auth?request_reference=$requestId',
      ),
      requestId,
    );
    expect(HikkaService.requestReferenceFromRedirect(requestId), requestId);
    expect(
      HikkaService.requestReferenceFromRedirect('https://hikka.io/'),
      isNull,
    );
  });

  test('fetches paginated anime lists and preserves Hikka slugs', () async {
    final storage = await createStorage();
    await connect(storage);
    final pages = <int>[];
    final client = MockClient((request) async {
      expect(request.url.path, '/watch/test-user/list');
      expect(request.headers['auth'], 'test-token');
      expect(jsonDecode(request.body), isEmpty);
      final page = int.parse(request.url.queryParameters['page']!);
      pages.add(page);
      final slug = page == 1 ? 'cowboy-bebop-d572ee' : 'another-title-123';
      return jsonResponse({
        'pagination': {'page': page, 'pages': 2, 'total': 2},
        'list': [
          {
            'status': page == 1 ? 'planned' : 'watching',
            'episodes': 2,
            'score': 8,
            'rewatches': 1,
            'created': 1710000000,
            'updated': 1710000001,
            'start_date': null,
            'end_date': null,
            'anime': {
              'mal_id': page,
              'slug': slug,
              'title_en': 'Title $page',
              'title_ja': 'Romanized $page',
              'title_native': 'Native $page',
              'image': 'https://cdn.hikka.io/$slug.jpg',
              'episodes_total': 12,
              'media_type': 'tv',
              'status': 'finished',
              'year': 2000,
            },
          },
        ],
      });
    });
    final service = HikkaService(
      storage,
      client: client,
      minimumRequestInterval: Duration.zero,
    );

    final items = await service.fetchList(MediaType.anime);

    expect(pages, [1, 2]);
    expect(items, hasLength(2));
    expect(items.first.service, ServiceType.hikka);
    expect(items.first.status, 'plan_to_watch');
    expect(items.first.originalStatus, 'planned');
    expect(items.first.malId, 1);
    expect(items.first.externalId, 'cowboy-bebop-d572ee');
    expect(items.first.totalProgress, 12);
    expect(
      MediaItem.fromJson(items.first.toJson()).externalId,
      'cowboy-bebop-d572ee',
    );
  });

  test('fetches manga lists from the manga read endpoint', () async {
    final storage = await createStorage();
    await connect(storage);
    final client = MockClient((request) async {
      expect(request.url.path, '/read/manga/test-user/list');
      return jsonResponse({
        'pagination': {'page': 1, 'pages': 1, 'total': 1},
        'list': [
          {
            'status': 'reading',
            'chapters': 7,
            'volumes': 2,
            'score': 9,
            'rereads': 0,
            'content': {
              'mal_id': 2,
              'slug': 'monster-54bb37',
              'title_en': 'Monster',
              'title_original': 'Monster',
              'title_native': 'MONSTER',
              'image': 'https://cdn.hikka.io/monster.jpg',
              'chapters': 162,
              'volumes': 18,
              'media_type': 'manga',
              'year': 1994,
            },
          },
        ],
      });
    });
    final service = HikkaService(
      storage,
      client: client,
      minimumRequestInterval: Duration.zero,
    );

    final items = await service.fetchList(MediaType.manga);

    expect(items.single.mediaType, MediaType.manga);
    expect(items.single.status, 'reading');
    expect(items.single.progress, 7);
    expect(items.single.totalProgress, 162);
    expect(items.single.externalId, 'monster-54bb37');
  });

  test('resolves MAL IDs for updates and deletes by Hikka slug', () async {
    final storage = await createStorage();
    await connect(storage);
    final calls = <http.Request>[];
    final client = MockClient((request) async {
      calls.add(request);
      if (request.url.path == '/integrations/mal/anime/1') {
        return jsonResponse({'mal_id': 1, 'slug': 'cowboy-bebop-d572ee'});
      }
      return jsonResponse({'success': true});
    });
    final service = HikkaService(
      storage,
      client: client,
      minimumRequestInterval: Duration.zero,
    );

    await service.updateItem(
      id: 1,
      malId: 1,
      type: MediaType.anime,
      status: 'plan_to_watch',
      score: 11,
      progress: 3,
    );
    await service.removeItem(
      id: 1,
      type: MediaType.anime,
      slug: 'cowboy-bebop-d572ee',
    );

    expect(calls[0].url.path, '/integrations/mal/anime/1');
    expect(calls[1].method, 'PUT');
    expect(calls[1].url.path, '/watch/cowboy-bebop-d572ee');
    expect(jsonDecode(calls[1].body), {
      'status': 'planned',
      'score': 10,
      'episodes': 3,
    });
    expect(calls[2].method, 'DELETE');
    expect(calls[2].url.path, '/watch/cowboy-bebop-d572ee');
  });

  test(
    'serializes requests and enforces the minimum request interval',
    () async {
      final storage = await createStorage();
      await connect(storage);
      final requestTimes = <DateTime>[];
      final service = HikkaService(
        storage,
        minimumRequestInterval: const Duration(milliseconds: 25),
        client: MockClient((_) async {
          requestTimes.add(DateTime.now());
          return jsonResponse({
            'reference': 'user-id',
            'username': 'hikka-user',
          });
        }),
      );

      await Future.wait([service.fetchProfile(), service.fetchProfile()]);

      expect(requestTimes, hasLength(2));
      expect(
        requestTimes[1].difference(requestTimes[0]),
        greaterThanOrEqualTo(const Duration(milliseconds: 24)),
      );
    },
  );

  test('does not retry a 429 response and accepts the next request', () async {
    final storage = await createStorage();
    await connect(storage);
    var requestCount = 0;
    final service = HikkaService(
      storage,
      minimumRequestInterval: Duration.zero,
      client: MockClient((_) async {
        requestCount++;
        if (requestCount == 1) {
          return http.Response(
            'rate limit exceeded',
            429,
            headers: {'retry-after': '0'},
          );
        }
        return jsonResponse({'reference': 'user-id', 'username': 'hikka-user'});
      }),
    );

    await expectLater(
      service.fetchProfile(),
      throwsA(
        isA<Exception>().having(
          (error) => error.toString(),
          'message',
          contains('Hikka rate limit exceeded (429)'),
        ),
      ),
    );
    expect(requestCount, 1);
    expect((await service.fetchProfile())['username'], 'hikka-user');
    expect(requestCount, 2);
  });
}
