import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:titan_life_os/core/result.dart';
import 'package:titan_life_os/features/exercise_library/application/exercise_library_controller.dart';
import 'package:titan_life_os/features/exercise_library/data/exercise_library_data.dart';
import 'package:titan_life_os/features/exercise_library/data/exercise_repository.dart';
import 'package:titan_life_os/features/exercise_library/domain/exercise_models.dart';
import 'package:titan_life_os/features/exercise_library/presentation/exercise_library_screen.dart';
import 'package:titan_life_os/features/exercise_library/presentation/exercise_tile.dart';

class _Gate implements ExerciseRepository {
  final Completer<Result<List<ExerciseInfo>>> completer = Completer();
  @override
  Future<Result<List<ExerciseInfo>>> loadAll() => completer.future;
}

class _Flaky implements ExerciseRepository {
  int calls = 0;
  @override
  Future<Result<List<ExerciseInfo>>> loadAll() async {
    calls++;
    return calls == 1 ? const Err(Failure('first try fails')) : Ok(kExerciseLibrary);
  }
}

Future<ExerciseLibraryController> _pump(
  WidgetTester tester,
  ExerciseRepository repo, {
  Size size = const Size(420, 900),
  bool load = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final controller = ExerciseLibraryController(repo);
  addTearDown(controller.dispose);
  await tester.pumpWidget(MaterialApp(home: ExerciseLibraryScreen(controller: controller)));
  if (load) {
    await controller.load();
    await tester.pump();
  }
  return controller;
}

void main() {
  testWidgets('shows a spinner while loading, then the exercises', (tester) async {
    final gate = _Gate();
    final c = await _pump(tester, gate, load: false);
    unawaited(c.load());
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    gate.completer.complete(Ok(kExerciseLibrary));
    await tester.pumpAndSettle();
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.byType(ExerciseTile), findsWidgets);
  });

  testWidgets('shows an error with Retry, and Retry recovers', (tester) async {
    final repo = _Flaky();
    await _pump(tester, repo);
    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.text('first try fails'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Something went wrong'), findsNothing);
    expect(find.byType(ExerciseTile), findsWidgets);
    expect(repo.calls, 2);
  });

  testWidgets('searching narrows the list', (tester) async {
    await _pump(tester, const StaticExerciseRepository());
    await tester.enterText(find.byType(TextField), 'incline push');
    await tester.pump();
    expect(find.text('Incline Push-ups'), findsOneWidget);
    expect(find.byType(ExerciseTile), findsOneWidget);
  });

  testWidgets('no matches shows an empty state that can be cleared', (tester) async {
    final c = await _pump(tester, const StaticExerciseRepository());
    await tester.enterText(find.byType(TextField), 'zzzz-nothing');
    await tester.pump();
    expect(find.text('No exercises match'), findsOneWidget);

    await tester.tap(find.text('Clear all filters'));
    await tester.pump();
    expect(c.filter.isEmpty, isTrue);
    expect(find.text('No exercises match'), findsNothing);
  });

  testWidgets('kind chips filter the list', (tester) async {
    final c = await _pump(tester, const StaticExerciseRepository());
    await tester.ensureVisible(find.widgetWithText(ChoiceChip, 'Yoga'));
    await tester.tap(find.widgetWithText(ChoiceChip, 'Yoga'));
    await tester.pumpAndSettle();
    expect(c.filter.kind, Kind.yoga);
    expect(c.visible.every((e) => e.kind == Kind.yoga), isTrue);
  });

  testWidgets('tapping an exercise opens its details', (tester) async {
    final c = await _pump(tester, const StaticExerciseRepository());
    final first = c.visible.first;
    await tester.tap(find.byType(ExerciseTile).first);
    await tester.pumpAndSettle();
    expect(find.text('Movement Instructions'), findsOneWidget);
    expect(find.text(first.tip), findsOneWidget);
  });

  testWidgets('the filter sheet changes the level filter', (tester) async {
    final c = await _pump(tester, const StaticExerciseRepository());
    await tester.tap(find.text('Filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Pro Titan'));
    await tester.pump();
    expect(c.filter.level, Level.proTitan);
    expect(c.visible.every((e) => e.level == Level.proTitan), isTrue);
  });

  testWidgets('phones get a list, wide screens get a grid', (tester) async {
    await _pump(tester, const StaticExerciseRepository(), size: const Size(420, 900));
    expect(find.byType(GridView), findsNothing);
  });

  testWidgets('wide screens use a multi-column grid', (tester) async {
    await _pump(tester, const StaticExerciseRepository(), size: const Size(1200, 900));
    expect(find.byType(GridView), findsOneWidget);
  });
}
