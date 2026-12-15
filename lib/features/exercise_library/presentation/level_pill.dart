import 'package:flutter/material.dart';

import '../domain/exercise_models.dart';
import 'exercise_style.dart';

/// Small coloured label showing a difficulty level.
class LevelPill extends StatelessWidget {
  const LevelPill(this.level, {super.key});

  final Level level;

  @override
  Widget build(BuildContext context) {
    final color = levelColor(level);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(40),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        level.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
      ),
    );
  }
}
