import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moesync/l10n/gen/app_localizations.dart';
import 'package:moesync/models/media_item.dart';
import 'package:moesync/providers/providers.dart';
import 'package:moesync/widgets/media/edit_media_dialog.dart';

void main() {
  testWidgets(
    'waits for library loading and keeps the dialog open until updates finish',
    (tester) async {
      final item = UnifiedMediaItem(
        malId: 402,
        title: 'Loading Anime',
        mediaType: MediaType.anime,
        services: {
          ServiceType.mal: const MediaItem(
            id: 402,
            title: 'Loading Anime',
            posterImage: '',
            service: ServiceType.mal,
            status: 'watching',
            score: 0,
            progress: 0,
            mediaType: MediaType.anime,
          ),
        },
      );
      final notifier = _LoadingMediaLibraryNotifier(item);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            mediaLibraryProvider.overrideWith(() => notifier),
            serviceDisplayStyleProvider.overrideWith(
              () => _TestServiceDisplayStyleNotifier(),
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: EditMediaDialog(item: item)),
          ),
        ),
      );

      final saveButton = find.byType(FilledButton);
      await tester.tap(saveButton);
      await tester.pump();

      expect(tester.widget<FilledButton>(saveButton).onPressed, isNull);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(notifier.updateCalls, 0);

      notifier.finishLoading();
      await tester.pump();
      await tester.pump();

      expect(notifier.updateCalls, 1);
      expect(find.byType(Dialog), findsOneWidget);

      notifier.updateCompleter.complete();
      await tester.pumpAndSettle();

      expect(find.byType(Dialog), findsNothing);
    },
  );
}

class _LoadingMediaLibraryNotifier extends MediaLibraryNotifier {
  _LoadingMediaLibraryNotifier(this.item);

  final UnifiedMediaItem item;
  final Completer<void> updateCompleter = Completer<void>();
  int updateCalls = 0;

  @override
  MediaLibraryState build() =>
      MediaLibraryState(isLoading: true, unifiedItems: [item]);

  void finishLoading() {
    state = state.copyWith(isLoading: false);
  }

  @override
  Future<void> updateItemDetails({
    required UnifiedMediaItem item,
    required String status,
    required int score,
    required int progress,
    Map<ServiceType, String> serviceStatuses = const {},
    Map<ServiceType, int> serviceProgresses = const {},
    Set<ServiceType>? servicesToUpdate,
  }) async {
    updateCalls++;
    await updateCompleter.future;
  }
}

class _TestServiceDisplayStyleNotifier extends ServiceDisplayStyleNotifier {
  @override
  ServiceDisplayStyle build() => ServiceDisplayStyle.text;
}
