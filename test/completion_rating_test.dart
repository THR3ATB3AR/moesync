import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moesync/l10n/gen/app_localizations.dart';
import 'package:moesync/models/media_item.dart';
import 'package:moesync/providers/providers.dart';
import 'package:moesync/services/storage_service.dart';
import 'package:moesync/widgets/media/completion_rating_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('asks for a rating when +1 reaches the known total', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService(await SharedPreferences.getInstance());
    final item = _anime(progress: 11, total: 12);
    final notifier = _RecordingMediaLibraryNotifier(item);
    final container = ProviderContainer(
      overrides: [
        storageServiceProvider.overrideWithValue(storage),
        mediaLibraryProvider.overrideWith(() => notifier),
      ],
    );
    addTearDown(container.dispose);

    var promptCount = 0;
    container
        .read(mediaLibraryProvider.notifier)
        .queueProgressChange(
          item,
          1,
          onCompletionRating: () async {
            promptCount++;
            return 9;
          },
        );

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    expect(promptCount, 1);
    expect(notifier.updatedProgress, 12);
    expect(notifier.updatedScore, 9);
  });

  testWidgets('does not ask for a rating when the setting is disabled', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService(await SharedPreferences.getInstance());
    await storage.setAskForCompletionRating(false);
    final item = _anime(progress: 11, total: 12);
    final notifier = _RecordingMediaLibraryNotifier(item);
    final container = ProviderContainer(
      overrides: [
        storageServiceProvider.overrideWithValue(storage),
        mediaLibraryProvider.overrideWith(() => notifier),
      ],
    );
    addTearDown(container.dispose);

    var promptCount = 0;
    container
        .read(mediaLibraryProvider.notifier)
        .queueProgressChange(
          item,
          1,
          onCompletionRating: () async {
            promptCount++;
            return 9;
          },
        );

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    expect(promptCount, 0);
    expect(notifier.updatedProgress, 12);
    expect(notifier.updatedScore, isNull);
  });

  testWidgets('asks when batched increments cross the known total', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService(await SharedPreferences.getInstance());
    final item = _anime(progress: 11, total: 12);
    final notifier = _RecordingMediaLibraryNotifier(item);
    final container = ProviderContainer(
      overrides: [
        storageServiceProvider.overrideWithValue(storage),
        mediaLibraryProvider.overrideWith(() => notifier),
      ],
    );
    addTearDown(container.dispose);

    var promptCount = 0;
    final library = container.read(mediaLibraryProvider.notifier);
    library.queueProgressChange(
      item,
      1,
      onCompletionRating: () async {
        promptCount++;
        return 8;
      },
    );
    library.queueProgressChange(
      item,
      1,
      onCompletionRating: () async {
        promptCount++;
        return 8;
      },
    );

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    expect(promptCount, 1);
    expect(notifier.updatedProgress, 13);
    expect(notifier.updatedScore, 8);
  });

  test('completion rating setting defaults to enabled and persists', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService(await SharedPreferences.getInstance());
    final container = ProviderContainer(
      overrides: [storageServiceProvider.overrideWithValue(storage)],
    );
    addTearDown(container.dispose);

    expect(container.read(completionRatingSettingProvider), isTrue);
    await container
        .read(completionRatingSettingProvider.notifier)
        .setEnabled(false);
    expect(container.read(completionRatingSettingProvider), isFalse);
    expect(storage.getAskForCompletionRating(), isFalse);
  });

  testWidgets('rating dialog returns the selected score', (tester) async {
    Future<int?>? result;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () {
                result = showCompletionRatingDialog(context, currentScore: 7);
              },
              child: const Text('Rate'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Rate'));
    await tester.pumpAndSettle();
    expect(find.text('How would you rate it?'), findsOneWidget);

    await tester.tap(find.text('Save rating'));
    await tester.pumpAndSettle();

    expect(await result, 7);
  });
}

UnifiedMediaItem _anime({required int progress, required int total}) =>
    UnifiedMediaItem(
      malId: 42,
      title: 'Test Anime',
      posterImage: '',
      mediaType: MediaType.anime,
      services: {
        ServiceType.mal: MediaItem(
          id: 42,
          title: 'Test Anime',
          posterImage: '',
          service: ServiceType.mal,
          status: 'watching',
          score: 0,
          progress: progress,
          totalProgress: total,
          mediaType: MediaType.anime,
        ),
      },
    );

class _RecordingMediaLibraryNotifier extends MediaLibraryNotifier {
  _RecordingMediaLibraryNotifier(this.item);

  final UnifiedMediaItem item;
  int? updatedProgress;
  int? updatedScore;

  @override
  MediaLibraryState build() => MediaLibraryState(unifiedItems: [item]);

  @override
  Future<void> updateProgress(
    UnifiedMediaItem item,
    int newProgress, {
    int? score,
  }) async {
    updatedProgress = newProgress;
    updatedScore = score;
  }
}
