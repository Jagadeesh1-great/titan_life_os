import 'exercise_models.dart';

const _unset = Object();

/// Immutable description of what the user is filtering by. All filtering
/// logic lives here (not in widgets) so it can be unit-tested.
class LibraryFilter {
  final String query;
  final Kind? kind;
  final Level? level;
  final Muscle? muscle;
  final Style? style;
  final BodySplit? split;
  final Venue? venue;
  final Environment environment;

  const LibraryFilter({
    this.query = '',
    this.kind,
    this.level,
    this.muscle,
    this.style,
    this.split,
    this.venue,
    this.environment = Environment.any,
  });

  static const empty = LibraryFilter();

  /// Pass `null` for a field to clear it; omit a field to keep it unchanged.
  LibraryFilter copyWith({
    String? query,
    Object? kind = _unset,
    Object? level = _unset,
    Object? muscle = _unset,
    Object? style = _unset,
    Object? split = _unset,
    Object? venue = _unset,
    Environment? environment,
  }) {
    return LibraryFilter(
      query: query ?? this.query,
      kind: identical(kind, _unset) ? this.kind : kind as Kind?,
      level: identical(level, _unset) ? this.level : level as Level?,
      muscle: identical(muscle, _unset) ? this.muscle : muscle as Muscle?,
      style: identical(style, _unset) ? this.style : style as Style?,
      split: identical(split, _unset) ? this.split : split as BodySplit?,
      venue: identical(venue, _unset) ? this.venue : venue as Venue?,
      environment: environment ?? this.environment,
    );
  }

  /// Number of filters set in the "Filters" sheet (kind and search are
  /// shown separately in the UI, so they are not counted here).
  int get sheetFilterCount =>
      [level, muscle, style, split, venue].where((f) => f != null).length +
      (environment == Environment.any ? 0 : 1);

  bool get isEmpty =>
      query.trim().isEmpty && kind == null && sheetFilterCount == 0;

  bool matches(ExerciseInfo e) {
    final q = query.trim().toLowerCase();
    if (q.isNotEmpty &&
        !e.name.toLowerCase().contains(q) &&
        !e.muscle.label.toLowerCase().contains(q)) {
      return false;
    }
    if (kind != null && e.kind != kind) return false;
    if (level != null && e.level != level) return false;
    if (muscle != null &&
        e.muscle != muscle &&
        !e.primaryMuscles.contains(muscle) &&
        !e.secondaryMuscles.contains(muscle)) {
      return false;
    }
    if (style != null && e.style != style) return false;
    if (split != null && !e.matchesSplit(split!)) return false;
    if (venue != null && !e.venues.contains(venue)) return false;
    if (environment == Environment.indoor && !e.indoor) return false;
    if (environment == Environment.outdoor && !e.outdoor) return false;
    return true;
  }

  /// Matching exercises ordered by level, then name (stable and predictable).
  List<ExerciseInfo> apply(List<ExerciseInfo> all) {
    final result = all.where(matches).toList();
    result.sort((a, b) {
      final byLevel = a.level.index.compareTo(b.level.index);
      return byLevel != 0 ? byLevel : a.name.compareTo(b.name);
    });
    return result;
  }
}
