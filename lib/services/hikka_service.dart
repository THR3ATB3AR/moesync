import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

import '../models/media_item.dart';
import 'storage_service.dart';

class HikkaService {
  static const _authority = 'api.hikka.io';
  static const _pageSize = 100;
  static const _rateLimitFallbackDelay = Duration(seconds: 30);
  static const _requestedScopes = [
    'read:user-details',
    'read:watchlist',
    'update:watchlist',
    'read:readlist',
    'update:readlist',
  ];

  final StorageService _storage;
  final http.Client _client;
  final Duration minimumRequestInterval;
  final Map<String, String> _slugsByMediaId = {};
  final Map<String, int> _totalProgressByMediaId = {};
  final Map<String, bool> _malIdAvailability = {};
  Future<void> _requestQueue = Future<void>.value();
  DateTime? _lastRequestAt;
  DateTime? _rateLimitedUntil;
  String? _usernameCache;

  HikkaService(
    this._storage, {
    http.Client? client,
    this.minimumRequestInterval = const Duration(seconds: 1),
  }) : _client = client ?? http.Client();

  ServiceCredentials get _credentials =>
      _storage.getCredentials(ServiceType.hikka);

  bool get isAuthenticated =>
      _credentials.isConnected &&
      (_credentials.accessToken?.trim().isNotEmpty ?? false);

  String? knownSlugForId(int id, MediaType type) =>
      _slugsByMediaId[_mediaKey(id, type)];

  void clearCache() {
    _slugsByMediaId.clear();
    _totalProgressByMediaId.clear();
    _malIdAvailability.clear();
    _usernameCache = null;
  }

  String authorizationUrl() {
    final clientReference = _credentials.clientId?.trim() ?? '';
    if (clientReference.isEmpty) {
      throw Exception(
        'HIKKA_CLIENT_ID is not configured. Add it to .env or build defines.',
      );
    }

    return Uri.https('hikka.io', '/oauth', {
      'reference': clientReference,
      'scope': _requestedScopes.join(','),
    }).toString();
  }

  static String? requestReferenceFromRedirect(String value) {
    final input = value.trim();
    if (input.isEmpty) return null;

    final uri = Uri.tryParse(input);
    if (uri != null) {
      for (final name in ['request_reference', 'reference']) {
        final reference = uri.queryParameters[name];
        if (reference != null && _isUuid(reference)) return reference;
      }
      if (uri.fragment.isNotEmpty) {
        final fragment = Uri.tryParse(uri.fragment);
        for (final name in ['request_reference', 'reference']) {
          final reference = fragment?.queryParameters[name];
          if (reference != null && _isUuid(reference)) return reference;
        }
      }
    }

    final match = RegExp(
      r'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}',
      caseSensitive: false,
    ).firstMatch(input);
    return match?.group(0);
  }

  static bool _isUuid(String value) => RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
    caseSensitive: false,
  ).hasMatch(value);

  Future<ServiceCredentials> completeAuthorization(
    String requestReference,
  ) async {
    final credentials = _credentials;
    final clientSecret = credentials.clientSecret?.trim() ?? '';
    if (clientSecret.isEmpty) {
      throw Exception(
        'HIKKA_CLIENT_SECRET is not configured. Add it to .env or build defines.',
      );
    }
    if (requestReference.trim().isEmpty) {
      throw ArgumentError.value(requestReference, 'requestReference');
    }

    final response = await _send(
      'POST',
      _uri('/auth/token'),
      body: {
        'request_reference': requestReference.trim(),
        'client_secret': clientSecret,
      },
      authenticated: false,
    );
    final data = _decodeObject(response, 'complete authorization');
    final token = data['secret'] as String?;
    if (token == null || token.isEmpty) {
      throw const FormatException(
        'Hikka token response is missing its secret.',
      );
    }

    final profile = await _fetchProfile(token);
    final username = profile['username'] as String?;
    if (username == null || username.trim().isEmpty) {
      throw const FormatException('Hikka profile response has no username.');
    }
    _usernameCache = username;
    return ServiceCredentials(
      accessToken: token,
      username: username,
      userId: profile['reference'] as String?,
      clientId: credentials.clientId,
      clientSecret: credentials.clientSecret,
      expiresAt: _dateTime(data['expiration']),
      isConnected: true,
    );
  }

  Future<Map<String, dynamic>> fetchProfile() async {
    final token = _requireToken();
    return _fetchProfile(token);
  }

  Future<List<MediaItem>> fetchList(MediaType type) async {
    _requireToken();
    final username = await _getUsername();
    final items = <MediaItem>[];
    var page = 1;
    var totalPages = 1;

    while (page <= totalPages) {
      final path = type == MediaType.anime
          ? '/watch/${Uri.encodeComponent(username)}/list'
          : '/read/manga/${Uri.encodeComponent(username)}/list';
      final response = await _send(
        'POST',
        _uri(path, query: {'page': '$page', 'size': '$_pageSize'}),
        body: const {},
      );
      final data = _decodeObject(response, 'fetch ${type.name} list');
      final list = data['list'];
      final pagination = data['pagination'];
      if (list is! List || pagination is! Map<String, dynamic>) {
        throw const FormatException(
          'Hikka list response has an invalid shape.',
        );
      }

      totalPages = _intValue(pagination['pages']) ?? page;
      for (final entry in list) {
        if (entry is! Map<String, dynamic>) {
          throw const FormatException('Hikka list contains an invalid entry.');
        }
        items.add(_parseListEntry(entry, type));
      }
      page++;
    }
    return items;
  }

  Future<Set<int>> resolveAvailableMalIds(
    Iterable<int> malIds,
    MediaType type,
  ) async {
    final requestedIds = malIds.where((id) => id > 0).toSet();
    if (requestedIds.isEmpty) return {};

    final availableIds = requestedIds
        .where((id) => _malIdAvailability[_mediaKey(id, type)] == true)
        .toSet();
    final idsToResolve = requestedIds
        .where((id) => !_malIdAvailability.containsKey(_mediaKey(id, type)))
        .toList();
    if (idsToResolve.isEmpty) return availableIds;

    final contentType = type == MediaType.anime ? 'anime' : 'manga';
    for (var start = 0; start < idsToResolve.length; start += 500) {
      final batch = idsToResolve.skip(start).take(500).toList();
      final response = await _send(
        'POST',
        _uri('/integrations/mal/$contentType'),
        body: {'mal_ids': batch},
        authenticated: false,
      );
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! List) {
        throw const FormatException(
          'Hikka MAL content list response is not a list.',
        );
      }

      final batchIds = batch.toSet();
      final contentByMalId = <int, Map<String, dynamic>>{};
      for (final entry in decoded) {
        if (entry == null) continue;
        if (entry is! Map<String, dynamic>) {
          throw const FormatException(
            'Hikka MAL content list contains an invalid entry.',
          );
        }
        final malId = _intValue(entry['mal_id']);
        final slug = entry['slug'];
        if (malId == null ||
            !batchIds.contains(malId) ||
            slug is! String ||
            slug.isEmpty) {
          continue;
        }
        contentByMalId[malId] = entry;
      }

      for (final id in batch) {
        _malIdAvailability[_mediaKey(id, type)] = contentByMalId.containsKey(
          id,
        );
      }
      for (final entry in contentByMalId.entries) {
        final malId = entry.key;
        availableIds.add(malId);
        _malIdAvailability[_mediaKey(malId, type)] = true;
        _slugsByMediaId[_mediaKey(malId, type)] = entry.value['slug'] as String;
        _cacheTotalProgress(malId, malId, type, entry.value);
      }
    }
    return availableIds;
  }

  Future<void> updateItem({
    required int id,
    required MediaType type,
    required String status,
    required int score,
    required int progress,
    int malId = 0,
    String? slug,
  }) async {
    final resolvedSlug = await _resolveSlug(
      id: id,
      malId: malId,
      type: type,
      slug: slug,
    );
    final normalizedStatus = _toHikkaStatus(status, type);
    final targetTotalProgress =
        _totalProgressByMediaId[_mediaKey(id, type)] ??
        (malId > 0 ? _totalProgressByMediaId[_mediaKey(malId, type)] : null);
    final normalizedProgress =
        targetTotalProgress != null && targetTotalProgress > 0
        ? progress.clamp(0, targetTotalProgress)
        : progress.clamp(0, 10000);
    final path = type == MediaType.anime
        ? '/watch/${Uri.encodeComponent(resolvedSlug)}'
        : '/read/manga/${Uri.encodeComponent(resolvedSlug)}';
    await _send(
      'PUT',
      _uri(path),
      body: {
        'status': normalizedStatus,
        'score': score.clamp(0, 10),
        if (type == MediaType.anime)
          'episodes': normalizedProgress
        else
          'chapters': normalizedProgress,
      },
    );
  }

  Future<void> removeItem({
    required int id,
    required MediaType type,
    int malId = 0,
    String? slug,
  }) async {
    final resolvedSlug = await _resolveSlug(
      id: id,
      malId: malId,
      type: type,
      slug: slug,
    );
    final path = type == MediaType.anime
        ? '/watch/${Uri.encodeComponent(resolvedSlug)}'
        : '/read/manga/${Uri.encodeComponent(resolvedSlug)}';
    await _send('DELETE', _uri(path));
  }

  Future<Map<String, dynamic>> fetchContent({
    required int id,
    required int malId,
    required MediaType type,
    String? slug,
  }) async {
    if (malId > 0) {
      final data = await _fetchContentByMalId(malId, type);
      final slug = data['slug'];
      if (slug is String && slug.isNotEmpty) {
        _slugsByMediaId[_mediaKey(id, type)] = slug;
      }
      return data;
    }

    final resolvedSlug = slug ?? knownSlugForId(id, type);
    if (resolvedSlug == null) {
      throw StateError('Hikka slug is unavailable for media ID $id.');
    }
    final path = type == MediaType.anime
        ? '/anime/${Uri.encodeComponent(resolvedSlug)}'
        : '/manga/${Uri.encodeComponent(resolvedSlug)}';
    final response = await _send('GET', _uri(path), authenticated: false);
    return _decodeObject(response, 'fetch media details');
  }

  Future<String> _resolveSlug({
    required int id,
    required int malId,
    required MediaType type,
    String? slug,
  }) async {
    if (slug != null && slug.isNotEmpty) {
      _slugsByMediaId[_mediaKey(id, type)] = slug;
      return slug;
    }
    final existingSlug = knownSlugForId(id, type);
    if (existingSlug != null) return existingSlug;

    final lookupId = malId > 0 ? malId : id;
    if (lookupId <= 0) {
      throw ArgumentError.value(
        lookupId,
        'malId',
        'A positive MAL ID is required.',
      );
    }
    final data = await _fetchContentByMalId(lookupId, type);
    _cacheTotalProgress(id, lookupId, type, data);
    final resolvedSlug = data['slug'];
    if (resolvedSlug is! String || resolvedSlug.isEmpty) {
      throw const FormatException('Hikka MAL lookup response has no slug.');
    }
    _slugsByMediaId[_mediaKey(id, type)] = resolvedSlug;
    _slugsByMediaId[_mediaKey(lookupId, type)] = resolvedSlug;
    return resolvedSlug;
  }

  Future<Map<String, dynamic>> _fetchContentByMalId(
    int malId,
    MediaType type,
  ) async {
    final contentType = type == MediaType.anime ? 'anime' : 'manga';
    final response = await _send(
      'GET',
      _uri('/integrations/mal/$contentType/$malId'),
      authenticated: false,
    );
    return _decodeObject(response, 'resolve MAL ID');
  }

  void _cacheTotalProgress(
    int id,
    int malId,
    MediaType type,
    Map<String, dynamic> content,
  ) {
    final totalProgress = _intValue(
      type == MediaType.anime ? content['episodes_total'] : content['chapters'],
    );
    if (totalProgress == null || totalProgress <= 0) return;
    _totalProgressByMediaId[_mediaKey(id, type)] = totalProgress;
    _totalProgressByMediaId[_mediaKey(malId, type)] = totalProgress;
  }

  MediaItem _parseListEntry(Map<String, dynamic> entry, MediaType type) {
    final contentKey = type == MediaType.anime ? 'anime' : 'content';
    final content = entry[contentKey];
    if (content is! Map<String, dynamic>) {
      throw FormatException('Hikka list entry is missing $contentKey.');
    }

    final malId = _intValue(content['mal_id']) ?? 0;
    final slug = content['slug'] as String? ?? '';
    final id = malId > 0 ? malId : _syntheticId(slug);
    if (slug.isNotEmpty) {
      _slugsByMediaId[_mediaKey(id, type)] = slug;
    }

    final originalStatus = entry['status'] as String? ?? '';
    final title = _firstText([
      content['title_en'],
      if (type == MediaType.anime) content['title_ja'],
      content['title_native'],
      content['title_original'],
      slug,
    ]);
    final japaneseTitle = _firstText([
      content['title_native'],
      content['title_original'],
    ]);
    final startDate = _dateTime(entry['start_date']);
    final endDate = _dateTime(entry['end_date']);
    final totalProgress = _intValue(
      type == MediaType.anime ? content['episodes_total'] : content['chapters'],
    );
    if (totalProgress != null && totalProgress > 0) {
      _totalProgressByMediaId[_mediaKey(id, type)] = totalProgress;
    }

    return MediaItem(
      id: id,
      externalId: slug.isNotEmpty ? slug : null,
      malId: malId > 0 ? malId : null,
      title: title,
      englishTitle: _nullableText(content['title_en']),
      japaneseTitle: _nullableText(japaneseTitle),
      romajiTitle: _nullableText(content['title_ja']),
      alternativeTitles: _alternativeTitles(content, title),
      status: _fromHikkaStatus(originalStatus, type),
      score: _intValue(entry['score']) ?? 0,
      progress:
          _intValue(
            type == MediaType.anime ? entry['episodes'] : entry['chapters'],
          ) ??
          0,
      totalProgress: totalProgress,
      mediaFormat: _nullableText(content['media_type']),
      releaseSeason: _nullableText(content['season']),
      releaseYear: _intValue(content['year']),
      posterImage: content['image'] as String? ?? '',
      service: ServiceType.hikka,
      mediaType: type,
      originalStatus: originalStatus,
      updatedAt: _dateTime(entry['updated']),
      createdAt: _dateTime(entry['created']),
      startDate: startDate,
      finishDate: endDate,
      repeatCount:
          _intValue(
            type == MediaType.anime ? entry['rewatches'] : entry['rereads'],
          ) ??
          0,
    );
  }

  Future<String> _getUsername() async {
    final storedUsername = _credentials.username?.trim();
    if (storedUsername != null && storedUsername.isNotEmpty) {
      return storedUsername;
    }
    final cached = _usernameCache;
    if (cached != null && cached.isNotEmpty) return cached;

    final profile = await fetchProfile();
    final username = profile['username'] as String?;
    if (username == null || username.trim().isEmpty) {
      throw const FormatException('Hikka profile response has no username.');
    }
    _usernameCache = username;
    return username;
  }

  Future<Map<String, dynamic>> _fetchProfile(String token) async {
    final response = await _send('GET', _uri('/user/me'), token: token);
    return _decodeObject(response, 'fetch profile');
  }

  String _requireToken() {
    if (!isAuthenticated) {
      throw StateError('Hikka account is not connected.');
    }
    return _credentials.accessToken!.trim();
  }

  Future<http.Response> _send(
    String method,
    Uri uri, {
    Object? body,
    String? token,
    bool authenticated = true,
  }) async {
    final response = await _enqueueRequest(() async {
      await _waitForRequestSlot();
      _lastRequestAt = DateTime.now();

      final headers = <String, String>{
        'Accept': 'application/json',
        if (body != null) 'Content-Type': 'application/json',
        if (authenticated) 'auth': token ?? _requireToken(),
      };
      final encodedBody = body == null ? null : jsonEncode(body);
      final request = switch (method) {
        'GET' => _client.get(uri, headers: headers),
        'POST' => _client.post(uri, headers: headers, body: encodedBody),
        'PUT' => _client.put(uri, headers: headers, body: encodedBody),
        'DELETE' => _client.delete(uri, headers: headers),
        _ => throw ArgumentError.value(method, 'method'),
      };
      final response = await request.timeout(const Duration(seconds: 30));
      if (response.statusCode == 429) {
        final retryAfter = _parseRetryAfter(response.headers['retry-after']);
        _rateLimitedUntil = DateTime.now().add(
          retryAfter ?? _rateLimitFallbackDelay,
        );
      }
      return response;
    });

    if (response.statusCode == 429) {
      final delay = _rateLimitedUntil?.difference(DateTime.now());
      final waitSeconds = delay == null || delay.isNegative
          ? 0
          : delay.inSeconds + (delay.inMilliseconds % 1000 == 0 ? 0 : 1);
      throw Exception(
        'Hikka rate limit exceeded (429). Requests are paused for at least '
        '$waitSeconds seconds. ${_errorDetail(response.body)}',
      );
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final detail = _errorDetail(response.body);
      throw Exception('Hikka request failed (${response.statusCode}): $detail');
    }
    return response;
  }

  Future<http.Response> _enqueueRequest(
    Future<http.Response> Function() request,
  ) {
    final completer = Completer<http.Response>();
    _requestQueue = _requestQueue.then((_) async {
      try {
        completer.complete(await request());
      } catch (error, stackTrace) {
        completer.completeError(error, stackTrace);
      }
    });
    return completer.future;
  }

  Future<void> _waitForRequestSlot() async {
    final now = DateTime.now();
    final nextRequestAt = _lastRequestAt?.add(minimumRequestInterval);
    DateTime? allowedAt = _rateLimitedUntil;
    if (nextRequestAt != null &&
        (allowedAt == null || nextRequestAt.isAfter(allowedAt))) {
      allowedAt = nextRequestAt;
    }
    if (allowedAt != null && allowedAt.isAfter(now)) {
      await Future<void>.delayed(allowedAt.difference(now));
    }
  }

  Duration? _parseRetryAfter(String? value) {
    final header = value?.trim();
    if (header == null || header.isEmpty) return null;
    final seconds = int.tryParse(header);
    if (seconds != null) {
      return Duration(seconds: seconds < 0 ? 0 : seconds);
    }
    try {
      final retryAt = HttpDate.parse(header).toUtc();
      final delay = retryAt.difference(DateTime.now().toUtc());
      return delay.isNegative ? Duration.zero : delay;
    } on FormatException {
      return null;
    }
  }

  Uri _uri(String path, {Map<String, String>? query}) =>
      Uri.https(_authority, path, query);

  Map<String, dynamic> _decodeObject(http.Response response, String operation) {
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw FormatException('Hikka $operation response is not an object.');
    }
    return decoded;
  }

  String _errorDetail(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        return (decoded['detail'] ?? decoded['message'] ?? body).toString();
      }
    } on FormatException {
      return body;
    }
    return body;
  }

  String _fromHikkaStatus(String status, MediaType type) {
    if (status == 'planned') {
      return type == MediaType.anime ? 'plan_to_watch' : 'plan_to_read';
    }
    return status;
  }

  String _toHikkaStatus(String status, MediaType type) {
    if (status == 'plan_to_watch' || status == 'plan_to_read') {
      return 'planned';
    }
    if (status == 'watching' && type == MediaType.manga) return 'reading';
    if (status == 'reading' && type == MediaType.anime) return 'watching';
    if (status == 'repeating' || status == 'rereading') {
      return type == MediaType.anime ? 'watching' : 'reading';
    }
    const animeStatuses = {
      'completed',
      'watching',
      'planned',
      'on_hold',
      'dropped',
    };
    const mangaStatuses = {
      'completed',
      'reading',
      'planned',
      'on_hold',
      'dropped',
    };
    final allowed = type == MediaType.anime ? animeStatuses : mangaStatuses;
    if (!allowed.contains(status)) {
      throw ArgumentError.value(status, 'status', 'Unsupported Hikka status.');
    }
    return status;
  }

  DateTime? _dateTime(Object? value) {
    if (value is num) {
      return DateTime.fromMillisecondsSinceEpoch(
        value.toInt() * 1000,
        isUtc: true,
      );
    }
    if (value is String) return DateTime.tryParse(value);
    return null;
  }

  int? _intValue(Object? value) => value is num ? value.toInt() : null;

  String _firstText(List<Object?> values) {
    for (final value in values) {
      final text = _nullableText(value);
      if (text != null) return text;
    }
    return 'Unknown';
  }

  List<String> _alternativeTitles(Map<String, dynamic> content, String title) {
    final titles = <String>{};
    for (final value in [
      content['title_native'],
      content['title_original'],
      content['title_ua'],
    ]) {
      final text = _nullableText(value);
      if (text != null && text != title) titles.add(text);
    }
    return titles.toList();
  }

  String? _nullableText(Object? value) {
    if (value is! String) return null;
    final text = value.trim();
    return text.isEmpty ? null : text;
  }

  String _mediaKey(int id, MediaType type) => '${type.name}:$id';

  int _syntheticId(String slug) {
    if (slug.isEmpty) {
      throw const FormatException(
        'Hikka media without a MAL ID must contain a slug.',
      );
    }
    final digest = sha256.convert(utf8.encode(slug)).bytes;
    final value =
        (digest[0] << 24) | (digest[1] << 16) | (digest[2] << 8) | digest[3];
    return 0x40000000 | (value & 0x3fffffff);
  }
}
