import 'package:flutter/material.dart';

import '../domain/exercise_models.dart';
import 'anatomy_interactive_widget.dart';
import 'level_pill.dart';

/// Opens the details of one exercise in a bottom sheet (centered and
/// width-limited on large screens).
Future<void> showExerciseDetail(BuildContext context, ExerciseInfo exercise) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    constraints: const BoxConstraints(maxWidth: 680, maxHeight: 850),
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
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurfaceVariant.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(exercise.name, style: theme.textTheme.headlineSmall),
                  ),
                  if (exercise.needsReview)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.amber.shade700),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.rate_review, size: 14, color: Colors.amber.shade700),
                          const SizedBox(width: 4),
                          Text('Review Pending', style: TextStyle(fontSize: 11, color: Colors.amber.shade800, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  LevelPill(exercise.level),
                  Chip(label: Text(exercise.kind.label)),
                  Chip(label: Text(exercise.style.label)),
                  Chip(label: Text(exercise.movement.name.toUpperCase())),
                ],
              ),
              const SizedBox(height: 16),

              // Visual movement slot (Placeholder vector illustration / graphic)
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFF1E2028), theme.colorScheme.surfaceVariant.withOpacity(0.3)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.colorScheme.outline.withOpacity(0.3)),
                ),
                child: Stack(
                  children: [
                    const Center(
                      child: Icon(Icons.fitness_center, size: 64, color: Color(0xFFFF6A3D)),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 12,
                      child: Text(
                        'Visual Guide: ${exercise.name}',
                        style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Anatomy Highlight
              Text('Muscle Anatomy', style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              AnatomyInteractiveWidget(
                primaryMuscles: exercise.primaryMuscles.isNotEmpty ? exercise.primaryMuscles : [exercise.muscle],
                secondaryMuscles: exercise.secondaryMuscles,
                compact: true,
              ),
              const SizedBox(height: 16),

              // Starting Position
              Text('Starting Position', style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceVariant.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(exercise.startingPosition, style: theme.textTheme.bodyMedium),
              ),
              const SizedBox(height: 16),

              // Movement Instructions / Steps
              Text('Movement Instructions', style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              for (int i = 0; i < exercise.movementSteps.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: const Color(0xFFFF6A3D),
                        child: Text('${i + 1}', style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(exercise.movementSteps[i], style: theme.textTheme.bodyMedium),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 16),

              // Common Mistakes
              if (exercise.commonMistakes.isNotEmpty) ...[
                Text('Common Mistakes', style: theme.textTheme.titleMedium?.copyWith(color: Colors.redAccent)),
                const SizedBox(height: 6),
                for (final mistake in exercise.commonMistakes)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.warning_amber, size: 16, color: Colors.redAccent),
                        const SizedBox(width: 8),
                        Expanded(child: Text(mistake, style: theme.textTheme.bodyMedium)),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
              ],

              // Safety Tips
              if (exercise.safetyTips.isNotEmpty) ...[
                Text('Beginner Safety Tips', style: theme.textTheme.titleMedium?.copyWith(color: Colors.greenAccent)),
                const SizedBox(height: 6),
                for (final safety in exercise.safetyTips)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.verified_user_outlined, size: 16, color: Colors.greenAccent),
                        const SizedBox(width: 8),
                        Expanded(child: Text(safety, style: theme.textTheme.bodyMedium)),
                      ],
                    ),
                  ),
                const SizedBox(height: 16),
              ],

              // Facts summary
              const Divider(),
              _Fact('Primary Muscle', exercise.muscle.label),
              _Fact('Target', exercise.targetLabel),
              if (exercise.restSeconds > 0) _Fact('Rest', '${exercise.restSeconds} sec'),
              _Fact('Equipment', exercise.equipment),
              _Fact('Venue', where),
              const SizedBox(height: 20),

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
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: theme.textTheme.bodySmall)),
          Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
