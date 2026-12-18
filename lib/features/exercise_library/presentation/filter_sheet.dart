import 'package:flutter/material.dart';

import '../../../core/widgets/notifier_builder.dart';
import '../application/exercise_library_controller.dart';
import '../domain/exercise_models.dart';
import '../domain/library_filter.dart';

Future<void> showFilterSheet(BuildContext context, ExerciseLibraryController controller) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    constraints: const BoxConstraints(maxWidth: 640),
    builder: (context) => FilterSheet(controller: controller),
  );
}

/// All the less-common filters in one sheet. Selections apply immediately.
class FilterSheet extends StatelessWidget {
  const FilterSheet({super.key, required this.controller});

  final ExerciseLibraryController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: NotifierBuilder(
        notifier: controller,
        builder: (context) {
          final f = controller.filter;
          final theme = Theme.of(context);
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Filters', style: theme.textTheme.titleLarge),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextButton(
                          onPressed: () => controller.updateFilter((f) => LibraryFilter(query: f.query, kind: f.kind)),
                          child: const Text('Reset'),
                        ),
                        const SizedBox(width: 4),
                        FilledButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Done'),
                        ),
                      ],
                    ),
                  ],
                ),
                _Section<Level>(
                  title: 'Level',
                  values: Level.values,
                  selected: f.level,
                  label: (v) => v.label,
                  onChanged: (v) => controller.updateFilter((f) => f.copyWith(level: v)),
                ),
                _Section<Muscle>(
                  title: 'Muscle',
                  values: Muscle.values,
                  selected: f.muscle,
                  label: (v) => v.label,
                  onChanged: (v) => controller.updateFilter((f) => f.copyWith(muscle: v)),
                ),
                _Section<Style>(
                  title: 'Style',
                  values: Style.values,
                  selected: f.style,
                  label: (v) => v.label,
                  onChanged: (v) => controller.updateFilter((f) => f.copyWith(style: v)),
                ),
                _Section<BodySplit>(
                  title: 'Body split',
                  values: BodySplit.values,
                  selected: f.split,
                  label: (v) => v.label,
                  onChanged: (v) => controller.updateFilter((f) => f.copyWith(split: v)),
                ),
                _Section<Venue>(
                  title: 'Place',
                  values: Venue.values,
                  selected: f.venue,
                  label: (v) => v.label,
                  onChanged: (v) => controller.updateFilter((f) => f.copyWith(venue: v)),
                ),
                Text('Indoor or outdoor', style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final e in Environment.values)
                      ChoiceChip(
                        label: Text(e.label),
                        selected: f.environment == e,
                        onSelected: (_) => controller.updateFilter((f) => f.copyWith(environment: e)),
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// A titled row of single-select chips with an "Any" option.
class _Section<T> extends StatelessWidget {
  const _Section({
    required this.title,
    required this.values,
    required this.selected,
    required this.label,
    required this.onChanged,
  });

  final String title;
  final List<T> values;
  final T? selected;
  final String Function(T value) label;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              ChoiceChip(
                label: const Text('Any'),
                selected: selected == null,
                onSelected: (_) => onChanged(null),
              ),
              for (final v in values)
                ChoiceChip(
                  label: Text(label(v)),
                  selected: selected == v,
                  onSelected: (_) => onChanged(v),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
