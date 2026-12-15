import 'package:flutter_test/flutter_test.dart';
import 'package:titan_life_os/features/exercise_library/data/exercise_library_data.dart';
import 'package:titan_life_os/features/exercise_library/domain/exercise_models.dart';

void main() {
  final all = kExerciseLibrary;

  test('library is large enough to be useful', () {
    expect(all.length, greaterThanOrEqualTo(200));
  });

  test('names are unique', () {
    final names = all.map((e) => e.name).toList();
    expect(names.toSet().length, equals(names.length));
  });

  test('every row has sane values', () {
    for (final e in all) {
      expect(e.name.trim().isNotEmpty, isTrue);
      expect(e.tip.trim().isNotEmpty, isTrue);
      expect(e.equipment.trim().isNotEmpty, isTrue);
      expect(e.sets, greaterThanOrEqualTo(1));
      expect(e.reps, greaterThan(0));
      expect(e.restSeconds, greaterThanOrEqualTo(0));
      expect(e.venueCode.isNotEmpty, isTrue);
      expect(e.venueCode.split('').every((c) => 'HGO'.contains(c)), isTrue);
    }
  });

  test('every muscle has at least 4 strength or cardio exercises', () {
    for (final m in Muscle.values) {
      final n = all
          .where((e) => e.muscle == m && (e.kind == Kind.strength || e.kind == Kind.cardio))
          .length;
      expect(n, greaterThanOrEqualTo(4));
    }
  });

  test('every muscle has at least one stretch', () {
    for (final m in Muscle.values) {
      expect(all.any((e) => e.muscle == m && e.kind == Kind.stretch), isTrue);
    }
  });

  test('all four levels exist for strength work', () {
    for (final l in Level.values) {
      final n = all.where((e) => e.kind == Kind.strength && e.level == l).length;
      expect(n, greaterThanOrEqualTo(10));
    }
  });

  test('every kind, style, venue and environment is represented', () {
    for (final k in Kind.values) {
      expect(all.any((e) => e.kind == k), isTrue);
    }
    for (final s in Style.values) {
      expect(all.any((e) => e.style == s), isTrue);
    }
    for (final v in Venue.values) {
      expect(all.where((e) => e.venues.contains(v)).length, greaterThanOrEqualTo(20));
    }
    expect(all.any((e) => e.indoor), isTrue);
    expect(all.any((e) => e.outdoor), isTrue);
  });

  test('yoga entries are consistent', () {
    final yoga = all.where((e) => e.kind == Kind.yoga).toList();
    expect(yoga.length, greaterThanOrEqualTo(15));
    for (final e in yoga) {
      expect(e.style, equals(Style.yoga));
      expect(e.movement, equals(Movement.flex));
    }
  });

  test('warm-ups and stretches are mobility work', () {
    for (final e in all.where((e) => e.kind == Kind.stretch)) {
      expect(e.style, equals(Style.mobility));
    }
    expect(all.where((e) => e.kind == Kind.warmup).length, greaterThanOrEqualTo(12));
  });

  test('every split filter has results', () {
    for (final s in BodySplit.values) {
      expect(all.where((e) => e.matchesSplit(s)).length, greaterThanOrEqualTo(10));
    }
  });
}
