import 'package:flutter/material.dart';
import 'package:moesync/l10n/gen/app_localizations.dart';

Future<int?> showCompletionRatingDialog(
  BuildContext context, {
  required int currentScore,
}) {
  var score = currentScore.clamp(1, 10).toInt();
  return showDialog<int>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) {
        final l = AppLocalizations.of(context);
        return AlertDialog(
          title: Text(l.completionRatingTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l.completionRatingPrompt),
              const SizedBox(height: 12),
              Text(
                '$score/10',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              Slider(
                value: score.toDouble(),
                min: 1,
                max: 10,
                divisions: 9,
                label: '$score',
                onChanged: (value) => setState(() => score = value.round()),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l.skipRating),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(score),
              child: Text(l.saveRating),
            ),
          ],
        );
      },
    ),
  );
}
