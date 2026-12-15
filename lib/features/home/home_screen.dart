import 'package:flutter/material.dart';

import '../../core/widgets/notifier_builder.dart';
import '../../core/widgets/responsive.dart';
import '../exercise_library/application/exercise_library_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.libraryController,
    required this.onOpenExercises,
  });

  final ExerciseLibraryController libraryController;
  final VoidCallback onOpenExercises;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Titan Life OS')),
      body: MaxWidth(
        maxWidth: 800,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Train smarter, anywhere.', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Your offline training companion for Android and the web.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            NotifierBuilder(
              notifier: libraryController,
              builder: (context) {
                final total = libraryController.totalCount;
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: const Icon(Icons.fitness_center),
                    title: const Text('Exercise Library'),
                    subtitle: Text(total == 0
                        ? 'Warm-ups, stretches, yoga and workouts by muscle'
                        : '$total exercises: warm-ups, stretches, yoga and workouts by muscle'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: onOpenExercises,
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Text('Coming next', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            const _RoadmapItem('Strength meters and level comparison'),
            const _RoadmapItem('Workout planner and starter plans'),
            const _RoadmapItem('Water, weight and sleep tracking'),
          ],
        ),
      ),
    );
  }
}

class _RoadmapItem extends StatelessWidget {
  const _RoadmapItem(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.schedule, size: 20),
      title: Text(text),
    );
  }
}
