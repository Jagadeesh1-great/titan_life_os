import 'package:flutter/material.dart';

import '../domain/exercise_models.dart';
import 'level_pill.dart';

/// Opens the details of one exercise in a bottom sheet (centered and
/// width-limited on large screens).
Future<void> showExerciseDetail(BuildContext context, ExerciseInfo exercise) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    constraints: const BoxConstraints(maxWidth: 640),
    builder: (context) => ExerciseDetailSheet(exercise: exercise),
  );
}

class ExerciseDetailSheet extends StatelessWidget {
  const ExerciseDetailSheet({super.key, required this.exercise});

  final ExerciseInfo exercise;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final where = [
      for (final v in Venue.values)
        if (exercise.venues.contains(v)) v.label,
    ].join(', ');
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exercise.name, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                LevelPill(exercise.level),
                Chip(label: Text(exercise.kind.label)),
                Chip(label: Text(exercise.style.label)),
              ],
            ),
            const SizedBox(height: 16),
            Text('How to', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(exercise.tip, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 16),
            _Fact('Muscle', exercise.muscle.label),
            _Fact('Target', exercise.targetLabel),
            if (exercise.restSeconds > 0) _Fact('Rest', '${exercise.restSeconds} sec'),
            _Fact('Equipment', exercise.equipment),
            _Fact('Where', where),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 96, child: Text(label, style: theme.textTheme.bodySmall)),
          Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
