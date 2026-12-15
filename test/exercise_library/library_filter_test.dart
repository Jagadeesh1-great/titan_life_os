import 'package:flutter_test/flutter_test.dart';
import 'package:titan_life_os/features/exercise_library/data/exercise_library_data.dart';
import 'package:titan_life_os/features/exercise_library/domain/exercise_models.dart';
import 'package:titan_life_os/features/exercise_library/domain/library_filter.dart';

void main() {
  final all = kExerciseLibrary;

  test('empty filter returns everything', () {
    expect(LibraryFilter.empty.apply(all).length, equals(all.length));
    expect(LibraryFilter.empty.isEmpty, isTrue);
  });

  test('search matches name case-insensitively', () {
    final r = const LibraryFilter(query: 'PUSH-UPS').apply(all);
    expect(r.isNotEmpty, isTrue);
    expect(r.every((e) => e.name.toLowerCase().contains('push-ups')), isTrue);
  });

  test('search also matches the muscle label', () {
    final r = const LibraryFilter(query: 'hamstrings').apply(all);
    expect(r.any((e) => e.muscle == Muscle.hamstrings), isTrue);
  });

  test('search with no match is empty', () {
    expect(const LibraryFilter(query: 'zzzz-not-an-exercise').apply(all).isEmpty, isTrue);
  });

  test('kind filter', () {
    final r = const LibraryFilter(kind: Kind.yoga).apply(all);
    expect(r.isNotEmpty, isTrue);
    expect(r.every((e) => e.kind == Kind.yoga), isTrue);
  });

  test('level filter', () {
    final r = const LibraryFilter(level: Level.proTitan).apply(all);
    expect(r.isNotEmpty, isTrue);
    expect(r.every((e) => e.level == Level.proTitan), isTrue);
  });

  test('muscle filter', () {
    final r = const LibraryFilter(muscle: Muscle.calves).apply(all);
    expect(r.isNotEmpty, isTrue);
    expect(r.every((e) => e.muscle == Muscle.calves), isTrue);
  });

  test('style filter', () {
    final r = const LibraryFilter(style: Style.aerobics).apply(all);
    expect(r.isNotEmpty, isTrue);
    expect(r.every((e) => e.style == Style.aerobics), isTrue);
  });

  test('split filter: upper body never includes quads', () {
    final r = const LibraryFilter(split: BodySplit.upper).apply(all);
    expect(r.isNotEmpty, isTrue);
    expect(r.any((e) => e.muscle == Muscle.quads), isFalse);
  });

  test('venue filter', () {
    final r = const LibraryFilter(venue: Venue.gym).apply(all);
    expect(r.every((e) => e.venues.contains(Venue.gym)), isTrue);
  });

  test('environment filter', () {
    final indoor = const LibraryFilter(environment: Environment.indoor).apply(all);
    final outdoor = const LibraryFilter(environment: Environment.outdoor).apply(all);
    expect(indoor.every((e) => e.indoor), isTrue);
    expect(outdoor.every((e) => e.outdoor), isTrue);
    expect(outdoor.isNotEmpty, isTrue);
  });

  test('filters combine (AND)', () {
    const f = LibraryFilter(level: Level.beginner, venue: Venue.home, kind: Kind.strength);
    final r = f.apply(all);
    expect(r.isNotEmpty, isTrue);
    expect(r.every((e) => e.level == Level.beginner && e.venues.contains(Venue.home) && e.kind == Kind.strength), isTrue);
  });

  test('results are ordered by level then name', () {
    final r = LibraryFilter.empty.apply(all);
    for (var i = 1; i < r.length; i++) {
      final a = r[i - 1];
      final b = r[i];
      final ok = a.level.index < b.level.index ||
          (a.level == b.level && a.name.compareTo(b.name) <= 0);
      expect(ok, isTrue);
    }
  });

  group('copyWith', () {
    test('omitted fields are kept', () {
      const f = LibraryFilter(level: Level.pro, muscle: Muscle.back);
      final g = f.copyWith(query: 'row');
      expect(g.level, equals(Level.pro));
      expect(g.muscle, equals(Muscle.back));
      expect(g.query, equals('row'));
    });

    test('null clears a field', () {
      const f = LibraryFilter(level: Level.pro, muscle: Muscle.back);
      final g = f.copyWith(level: null);
      expect(g.level, isNull);
      expect(g.muscle, equals(Muscle.back));
    });
  });

  group('counts', () {
    test('sheetFilterCount ignores query and kind', () {
      const f = LibraryFilter(query: 'a', kind: Kind.cardio);
      expect(f.sheetFilterCount, equals(0));
      expect(f.isEmpty, isFalse);
    });

    test('sheetFilterCount counts set filters and environment', () {
      const f = LibraryFilter(level: Level.pro, split: BodySplit.push, environment: Environment.indoor);
      expect(f.sheetFilterCount, equals(3));
    });
  });
}
