import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:titan_life_os/features/exercise_library/data/exercise_repository.dart';
import 'package:titan_life_os/features/exercise_library/domain/exercise_models.dart';
import 'package:titan_life_os/features/exercise_library/domain/library_filter.dart';
import 'package:titan_life_os/features/exercise_library/presentation/anatomy_interactive_widget.dart';
import 'package:titan_life_os/features/exercise_library/presentation/exercise_library_screen.dart';
import 'package:titan_life_os/features/exercise_library/application/exercise_library_controller.dart';

void main() {
  group('Phase 1 Exercise Anatomy & Guide Models', () {
    test('ExerciseInfo provides robust defaults for new guide fields', () {
      const e = ExerciseInfo(
        name: 'Push-up',
        muscle: Muscle.chest,
        kind: Kind.strength,
        style: Style.calisthenics,
        movement: Movement.push,
        level: Level.beginner,
        venueCode: 'HO',
        equipment: 'None',
        sets: 3,
        reps: 10,
        timed: false,
        restSeconds: 60,
        tip: 'Keep body straight.',
      );

      expect(e.primaryMuscles, contains(Muscle.chest));
      expect(e.secondaryMuscles, isEmpty);
      expect(e.startingPosition.isNotEmpty, isTrue);
      expect(e.movementSteps, contains('Keep body straight.'));
      expect(e.needsReview, isTrue);
    });

    test('LibraryFilter matches primary and secondary muscles', () {
      const e = ExerciseInfo(
        name: 'Bench Press',
        muscle: Muscle.chest,
        kind: Kind.strength,
        style: Style.weightTraining,
        movement: Movement.push,
        level: Level.intermediate,
        venueCode: 'G',
        equipment: 'Barbell',
        sets: 4,
        reps: 8,
        timed: false,
        restSeconds: 90,
        tip: 'Press up.',
        primaryMuscles: [Muscle.chest],
        secondaryMuscles: [Muscle.triceps, Muscle.shoulders],
      );

      const filterChest = LibraryFilter(muscle: Muscle.chest);
      const filterTriceps = LibraryFilter(muscle: Muscle.triceps);
      const filterBack = LibraryFilter(muscle: Muscle.back);

      expect(filterChest.matches(e), isTrue);
      expect(filterTriceps.matches(e), isTrue);
      expect(filterBack.matches(e), isFalse);
    });
  });

  group('Anatomy Interactive Widget Tests', () {
    testWidgets('renders front and back views and allows toggling', (tester) async {
      Muscle? selected;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AnatomyInteractiveWidget(
              selectedMuscle: selected,
              onMuscleSelected: (m) => selected = m,
            ),
          ),
        ),
      );

      expect(find.text('Anatomy: Front View'), findsOneWidget);
      expect(find.byType(InteractiveViewer), findsOneWidget);

      // Tap Back view toggle segment
      await tester.tap(find.descendant(of: find.byType(SegmentedButton<bool>), matching: find.text('Back')));
      await tester.pumpAndSettle();
      expect(find.text('Anatomy: Back View'), findsOneWidget);
    });

    testWidgets('filtering from anatomy widget updates controller', (tester) async {
      final controller = ExerciseLibraryController(const StaticExerciseRepository());
      addTearDown(controller.dispose);
      await controller.load();

      await tester.pumpWidget(
        MaterialApp(
          home: ExerciseLibraryScreen(controller: controller),
        ),
      );

      // Open Anatomy Map
      await tester.tap(find.text('Anatomy Map'));
      await tester.pumpAndSettle();
      expect(find.byType(AnatomyInteractiveWidget), findsOneWidget);

      // Tap 'Chest' choice chip in anatomy widget
      final chestChip = find.widgetWithText(ChoiceChip, 'Chest');
      await tester.ensureVisible(chestChip);
      await tester.pumpAndSettle();
      await tester.tap(chestChip);
      await tester.pumpAndSettle();

      expect(controller.filter.muscle, equals(Muscle.chest));
      expect(controller.visible.every((e) => e.muscle == Muscle.chest || e.primaryMuscles.contains(Muscle.chest)), isTrue);
    });
  });
}
