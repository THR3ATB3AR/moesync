import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moesync/models/media_item.dart';
import 'package:moesync/providers/providers.dart';
import 'package:moesync/services/anilist_service.dart';
import 'package:moesync/services/anime_api_mapping_service.dart';
import 'package:moesync/services/kitsu_service.dart';
import 'package:moesync/services/mal_service.dart';
import 'package:moesync/services/shikimori_service.dart';
import 'package:moesync/services/simkl_service.dart';
import 'package:moesync/services/storage_service.dart';
import 'package:moesync/services/sync_engine.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'an older scan cannot replace results for the newly selected media type',
    () async {
      SharedPreferences.setMockInitialValues({});
      final storage = StorageService(await SharedPreferences.getInstance());
      final engine = _DelayedSyncEngine(storage);
      final container = ProviderContainer(
        overrides: [
          storageServiceProvider.overrideWithValue(storage),
          syncEngineProvider.overrideWithValue(engine),
        ],
      );
      addTearDown(container.dispose);

      container.read(syncProvider);
      await Future<void>.delayed(Duration.zero);
      expect(engine.scans.keys, contains(MediaType.anime));

      container.read(syncProvider.notifier).setMediaType(MediaType.manga);
      await Future<void>.delayed(Duration.zero);
      expect(
        engine.scans.keys,
        containsAll([MediaType.anime, MediaType.manga]),
      );

      engine.scans[MediaType.manga]!.complete([_action(MediaType.manga)]);
      await Future<void>.delayed(Duration.zero);
      expect(
        container.read(syncProvider).pendingActions.single.mediaType,
        MediaType.manga,
      );

      engine.scans[MediaType.anime]!.complete([_action(MediaType.anime)]);
      await Future<void>.delayed(Duration.zero);

      final state = container.read(syncProvider);
      expect(state.mediaType, MediaType.manga);
      expect(state.pendingActions.single.mediaType, MediaType.manga);
      expect(state.isScanning, isFalse);
    },
  );

  test(
    'removes actions after success and keeps failed actions pending',
    () async {
      SharedPreferences.setMockInitialValues({});
      final storage = StorageService(await SharedPreferences.getInstance());
      final firstAction = _action(MediaType.anime);
      final secondAction = SyncAction(
        targetService: ServiceType.kitsu,
        targetId: 2,
        title: 'Second Anime',
        posterImage: '',
        mediaType: MediaType.anime,
        newStatus: 'watching',
        newScore: 0,
        newProgress: 0,
        isAdd: true,
      );
      final engine = _ControlledSyncEngine(storage, [
        firstAction,
        secondAction,
      ]);
      final container = ProviderContainer(
        overrides: [
          storageServiceProvider.overrideWithValue(storage),
          syncEngineProvider.overrideWithValue(engine),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(syncProvider.notifier);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(syncProvider).pendingActions, [
        firstAction,
        secondAction,
      ]);

      notifier.selectAll(true);
      final syncFuture = notifier.executeSync();
      await Future<void>.delayed(Duration.zero);
      expect(container.read(syncProvider).pendingActions, [
        firstAction,
        secondAction,
      ]);

      engine.executionResults.single.complete(true);
      await Future<void>.delayed(Duration.zero);
      expect(engine.executionResults, hasLength(2));
      expect(container.read(syncProvider).pendingActions, [secondAction]);

      engine.actionsToReturn = [secondAction];
      engine.executionResults[1].complete(false);
      await syncFuture;
      expect(container.read(syncProvider).pendingActions, [secondAction]);
    },
  );

  test(
    'keeps a service loading until both anime and manga lists finish',
    () async {
      SharedPreferences.setMockInitialValues({});
      final storage = StorageService(await SharedPreferences.getInstance());
      final engine = _DelayedLibraryEngine(storage);
      final container = ProviderContainer(
        overrides: [
          storageServiceProvider.overrideWithValue(storage),
          syncEngineProvider.overrideWithValue(engine),
        ],
      );
      addTearDown(container.dispose);

      final finished = Completer<void>();
      final subscription = container.listen(mediaLibraryProvider, (
        previous,
        next,
      ) {
        if (previous?.isLoading == true &&
            !next.isLoading &&
            next.loadingServices.isEmpty &&
            !finished.isCompleted) {
          finished.complete();
        }
      });
      addTearDown(subscription.close);
      await Future<void>.delayed(Duration.zero);

      expect(container.read(mediaLibraryProvider).loadingServices, {
        ServiceType.mal,
      });

      engine.lists[MediaType.anime]!.complete([]);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(mediaLibraryProvider).loadingServices, {
        ServiceType.mal,
      });

      engine.lists[MediaType.manga]!.complete([]);
      await finished.future.timeout(const Duration(seconds: 1));
      expect(container.read(mediaLibraryProvider).loadingServices, isEmpty);
    },
  );
}

SyncAction _action(MediaType mediaType) => SyncAction(
  targetService: ServiceType.anilist,
  targetId: mediaType == MediaType.anime ? 1 : 2,
  title: mediaType == MediaType.anime ? 'Anime' : 'Manga',
  posterImage: '',
  mediaType: mediaType,
  newStatus: mediaType == MediaType.anime ? 'watching' : 'reading',
  newScore: 0,
  newProgress: 0,
  isAdd: true,
);

class _DelayedSyncEngine extends SyncEngine {
  _DelayedSyncEngine(StorageService storage)
    : super(
        mal: MalService(storage),
        anilist: AnilistService(storage),
        kitsu: KitsuService(storage),
        shikimori: ShikimoriService(storage),
        simkl: SimklService(storage),
        animeApi: AnimeApiMappingService(storage),
      );

  final Map<MediaType, Completer<List<SyncAction>>> scans = {};

  @override
  Future<List<SyncAction>> computeSyncActions({
    required ServiceType primaryService,
    required MediaType mediaType,
    bool onlyExisting = false,
    bool forceRefresh = false,
    Map<ServiceType, String>? errorsOut,
  }) {
    final completer = Completer<List<SyncAction>>();
    scans[mediaType] = completer;
    return completer.future;
  }
}

class _ControlledSyncEngine extends SyncEngine {
  _ControlledSyncEngine(StorageService storage, this.actionsToReturn)
    : super(
        mal: MalService(storage),
        anilist: AnilistService(storage),
        kitsu: KitsuService(storage),
        shikimori: ShikimoriService(storage),
        simkl: SimklService(storage),
        animeApi: AnimeApiMappingService(storage),
      );

  List<SyncAction> actionsToReturn;
  final List<Completer<bool>> executionResults = [];

  @override
  Future<List<SyncAction>> computeSyncActions({
    required ServiceType primaryService,
    required MediaType mediaType,
    bool onlyExisting = false,
    bool forceRefresh = false,
    Map<ServiceType, String>? errorsOut,
  }) async => actionsToReturn;

  @override
  Future<bool> executeAction(SyncAction action) {
    final result = Completer<bool>();
    executionResults.add(result);
    return result.future;
  }
}

class _DelayedLibraryEngine extends SyncEngine {
  _DelayedLibraryEngine(StorageService storage)
    : super(
        mal: MalService(storage),
        anilist: AnilistService(storage),
        kitsu: KitsuService(storage),
        shikimori: ShikimoriService(storage),
        simkl: SimklService(storage),
        animeApi: AnimeApiMappingService(storage),
      );

  final Map<MediaType, Completer<List<UnifiedMediaItem>>> lists = {
    MediaType.anime: Completer<List<UnifiedMediaItem>>(),
    MediaType.manga: Completer<List<UnifiedMediaItem>>(),
  };

  @override
  Future<List<UnifiedMediaItem>> buildUnifiedList(
    MediaType type, {
    bool forceRefresh = false,
    Map<ServiceType, String>? errorsOut,
    FutureOr<void> Function(ServiceType service, bool isLoading)?
    onServiceLoading,
    FutureOr<void> Function(List<UnifiedMediaItem> items)? onItemsLoaded,
  }) async {
    await onServiceLoading?.call(ServiceType.mal, true);
    try {
      final items = await lists[type]!.future;
      await onItemsLoaded?.call(items);
      return items;
    } finally {
      await onServiceLoading?.call(ServiceType.mal, false);
    }
  }
}
