import 'package:flutter_test/flutter_test.dart';
import 'package:titan_life_os/features/exercise_library/domain/exercise_models.dart';

ExerciseInfo make({
  Muscle muscle = Muscle.chest,
  Movement movement = Movement.push,
  String venues = 'HG',
  int sets = 3,
  int reps = 10,
  bool timed = false,
}) =>
    ExerciseInfo(
      name: 'Test',
      muscle: muscle,
      kind: Kind.strength,
      style: Style.calisthenics,
      movement: movement,
      level: Level.beginner,
      venueCode: venues,
      equipment: 'None',
      sets: sets,
      reps: reps,
      timed: timed,
      restSeconds: 30,
      tip: 'tip',
    );

void main() {
  group('targetLabel', () {
    test('reps', () => expect(make().targetLabel, equals('3 × 10 reps')));
    test('seconds', () => expect(make(reps: 30, timed: true).targetLabel, equals('3 × 30 sec')));
    test('minutes for long holds', () {
      expect(make(sets: 1, reps: 1200, timed: true).targetLabel, equals('20 min'));
    });
    test('single set hides the multiplier', () {
      expect(make(sets: 1).targetLabel, equals('10 reps'));
    });
  });

  group('venues', () {
    test('parses the venue code', () {
      final e = make(venues: 'HO');
      expect(e.venues.length, equals(2));
      expect(e.venues.contains(Venue.home), isTrue);
      expect(e.venues.contains(Venue.outdoor), isTrue);
      expect(e.venues.contains(Venue.gym), isFalse);
    });
    test('indoor and outdoor flags', () {
      expect(make(venues: 'G').indoor, isTrue);
      expect(make(venues: 'G').outdoor, isFalse);
      expect(make(venues: 'O').indoor, isFalse);
      expect(make(venues: 'O').outdoor, isTrue);
    });
  });

  group('matchesSplit', () {
    test('upper vs lower by muscle', () {
      expect(make(muscle: Muscle.chest).matchesSplit(BodySplit.upper), isTrue);
      expect(make(muscle: Muscle.chest).matchesSplit(BodySplit.lower), isFalse);
      expect(make(muscle: Muscle.quads).matchesSplit(BodySplit.lower), isTrue);
    });
    test('push pull legs by movement', () {
      expect(make(movement: Movement.pull).matchesSplit(BodySplit.pull), isTrue);
      expect(make(movement: Movement.pull).matchesSplit(BodySplit.push), isFalse);
      expect(make(movement: Movement.legs).matchesSplit(BodySplit.legs), isTrue);
    });
    test('core and full body', () {
      expect(make(muscle: Muscle.abs).matchesSplit(BodySplit.core), isTrue);
      expect(make(muscle: Muscle.fullBody).matchesSplit(BodySplit.fullBody), isTrue);
      expect(make(muscle: Muscle.chest).matchesSplit(BodySplit.fullBody), isFalse);
    });
  });

  test('labels exist for every enum value', () {
    for (final v in Muscle.values) {
      expect(v.label.isNotEmpty, isTrue);
    }
    for (final v in Kind.values) {
      expect(v.label.isNotEmpty, isTrue);
    }
    for (final v in Style.values) {
      expect(v.label.isNotEmpty, isTrue);
    }
    for (final v in Level.values) {
      expect(v.label.isNotEmpty, isTrue);
    }
    for (final v in BodySplit.values) {
      expect(v.label.isNotEmpty, isTrue);
    }
    for (final v in Venue.values) {
      expect(v.label.isNotEmpty, isTrue);
    }
    for (final v in Environment.values) {
      expect(v.label.isNotEmpty, isTrue);
    }
    expect(Level.proTitan.label, equals('Pro Titan'));
  });
}
