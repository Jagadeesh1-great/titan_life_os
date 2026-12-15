import 'package:flutter/material.dart';

import '../domain/exercise_models.dart';
import 'exercise_style.dart';
import 'level_pill.dart';

class ExerciseTile extends StatelessWidget {
  const ExerciseTile({super.key, required this.exercise, required this.onTap});

  final ExerciseInfo exercise;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(child: Icon(kindIcon(exercise.kind))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.name,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${exercise.muscle.label} · ${exercise.style.label}',
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        LevelPill(exercise.level),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            exercise.targetLabel,
                            style: theme.textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final v in Venue.values)
                    if (exercise.venues.contains(v))
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 1),
                        child: Icon(venueIcon(v), size: 14, semanticLabel: v.label),
                      ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
