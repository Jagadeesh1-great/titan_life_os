import 'package:flutter/material.dart';

import '../../../core/widgets/async_view.dart';
import '../../../core/widgets/notifier_builder.dart';
import '../../../core/widgets/responsive.dart';
import '../../../core/widgets/status_views.dart';
import '../application/exercise_library_controller.dart';
import '../domain/exercise_models.dart';
import 'anatomy_interactive_widget.dart';
import 'exercise_detail_sheet.dart';
import 'exercise_tile.dart';
import 'filter_sheet.dart';

/// Browse, search and filter the exercise library. Uses a list on phones
/// and a multi-column grid on wide screens, with an interactive anatomy map.
class ExerciseLibraryScreen extends StatefulWidget {
  const ExerciseLibraryScreen({super.key, required this.controller});

  final ExerciseLibraryController controller;

  @override
  State<ExerciseLibraryScreen> createState() => _ExerciseLibraryScreenState();
}

class _ExerciseLibraryScreenState extends State<ExerciseLibraryScreen> {
  final TextEditingController _search = TextEditingController();
  bool _showAnatomy = false;

  ExerciseLibraryController get _c => widget.controller;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _clearAll() {
    _search.clear();
    _c.clearFilters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise Library & Anatomy')),
      body: MaxWidth(
        child: NotifierBuilder(
          notifier: _c,
          builder: (context) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: TextField(
                    controller: _search,
                    textInputAction: TextInputAction.search,
                    onChanged: (q) => _c.updateFilter((f) => f.copyWith(query: q)),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: 'Search exercises or muscles',
                      border: const OutlineInputBorder(),
                      isDense: true,
                      suffixIcon: _c.filter.query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Clear search',
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                _search.clear();
                                _c.updateFilter((f) => f.copyWith(query: ''));
                              },
                            ),
                    ),
                  ),
                ),
                _KindChips(controller: _c),
                _FilterBar(
                  controller: _c,
                  onClear: _clearAll,
                  showAnatomy: _showAnatomy,
                  onToggleAnatomy: () => setState(() => _showAnatomy = !_showAnatomy),
                ),
                if (_showAnatomy)
                  AnatomyInteractiveWidget(
                    selectedMuscle: _c.filter.muscle,
                    onMuscleSelected: (m) => _c.updateFilter((f) => f.copyWith(muscle: m)),
                  ),
                const Divider(height: 1),
                Expanded(
                  child: AsyncView<List<ExerciseInfo>>(
                    state: _c.state,
                    onRetry: _c.load,
                    data: (context, _) => _ResultList(controller: _c, onClear: _clearAll),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _KindChips extends StatelessWidget {
  const _KindChips({required this.controller});

  final ExerciseLibraryController controller;

  @override
  Widget build(BuildContext context) {
    final selected = controller.filter.kind;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          ChoiceChip(
            label: const Text('All'),
            selected: selected == null,
            onSelected: (_) => controller.updateFilter((f) => f.copyWith(kind: null)),
          ),
          for (final k in Kind.values)
            ChoiceChip(
              label: Text(k.label),
              selected: selected == k,
              onSelected: (_) => controller.updateFilter((f) => f.copyWith(kind: k)),
            ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.controller,
    required this.onClear,
    required this.showAnatomy,
    required this.onToggleAnatomy,
  });

  final ExerciseLibraryController controller;
  final VoidCallback onClear;
  final bool showAnatomy;
  final VoidCallback onToggleAnatomy;

  @override
  Widget build(BuildContext context) {
    final count = controller.filter.sheetFilterCount;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Row(
        children: [
          OutlinedButton.icon(
            onPressed: () => showFilterSheet(context, controller),
            icon: const Icon(Icons.tune),
            label: Text(count > 0 ? 'Filters ($count)' : 'Filters'),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: onToggleAnatomy,
            icon: Icon(showAnatomy ? Icons.visibility_off : Icons.accessibility),
            label: Text(showAnatomy ? 'Hide Anatomy' : 'Anatomy Map'),
          ),
          if (!controller.filter.isEmpty) ...[
            const SizedBox(width: 8),
            Flexible(
              child: TextButton(
                onPressed: onClear,
                child: const Text('Clear all', overflow: TextOverflow.ellipsis),
              ),
            ),
          ],
          const Spacer(),
          Flexible(
            child: Text(
              '${controller.visible.length} exercises',
              style: Theme.of(context).textTheme.bodySmall,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultList extends StatelessWidget {
  const _ResultList({required this.controller, required this.onClear});

  final ExerciseLibraryController controller;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final items = controller.visible;
    if (items.isEmpty) {
      return MessageView(
        icon: Icons.search_off,
        title: 'No exercises match',
        message: 'Try removing a filter or searching for something else.',
        actionLabel: controller.filter.isEmpty ? null : 'Clear all filters',
        onAction: controller.filter.isEmpty ? null : onClear,
      );
    }

    Widget tile(ExerciseInfo e) => ExerciseTile(
          exercise: e,
          onTap: () => showExerciseDetail(context, e),
        );

    if (isExpandedWidth(context)) {
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 480,
          mainAxisExtent: 112,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: items.length,
        itemBuilder: (context, i) => tile(items[i]),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (context, i) => const SizedBox(height: 8),
      itemBuilder: (context, i) => tile(items[i]),
    );
  }
}
