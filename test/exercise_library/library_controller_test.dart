import 'package:flutter_test/flutter_test.dart';
import 'package:titan_life_os/core/load_state.dart';
import 'package:titan_life_os/core/result.dart';
import 'package:titan_life_os/features/exercise_library/application/exercise_library_controller.dart';
import 'package:titan_life_os/features/exercise_library/data/exercise_library_data.dart';
import 'package:titan_life_os/features/exercise_library/data/exercise_repository.dart';
import 'package:titan_life_os/features/exercise_library/domain/exercise_models.dart';
import 'package:titan_life_os/features/exercise_library/domain/library_filter.dart';

class _FailingRepo implements ExerciseRepository {
  @override
  Future<Result<List<ExerciseInfo>>> loadAll() async => const Err(Failure('No data'));
}

class _ThrowingRepo implements ExerciseRepository {
  @override
  Future<Result<List<ExerciseInfo>>> loadAll() async => throw StateError('disk on fire');
}

/// Fails the first time, then succeeds - to test "Retry".
class _FlakyRepo implements ExerciseRepository {
  int calls = 0;
  @override
  Future<Result<List<ExerciseInfo>>> loadAll() async {
    calls++;
    return calls == 1 ? const Err(Failure('first try fails')) : Ok(kExerciseLibrary);
  }
}

void main() {
  test('starts in Loading with nothing visible', () {
    final c = ExerciseLibraryController(const StaticExerciseRepository());
    expect(c.state, isA<Loading<List<ExerciseInfo>>>());
    expect(c.visible.isEmpty, isTrue);
  });

  test('load() success shows every exercise', () async {
    final c = ExerciseLibraryController(const StaticExerciseRepository());
    await c.load();
    expect(c.state, isA<Loaded<List<ExerciseInfo>>>());
    expect(c.visible.length, equals(kExerciseLibrary.length));
    expect(c.totalCount, equals(kExerciseLibrary.length));
  });

  test('load() reports Failure from the repository', () async {
    final c = ExerciseLibraryController(_FailingRepo());
    await c.load();
    final s = c.state;
    expect(s, isA<LoadError<List<ExerciseInfo>>>());
    expect((s as LoadError<List<ExerciseInfo>>).failure.message, equals('No data'));
    expect(c.visible.isEmpty, isTrue);
  });

  test('load() turns thrown errors into a LoadError', () async {
    final c = ExerciseLibraryController(_ThrowingRepo());
    await c.load();
    expect(c.state, isA<LoadError<List<ExerciseInfo>>>());
  });

  test('retry after failure succeeds', () async {
    final repo = _FlakyRepo();
    final c = ExerciseLibraryController(repo);
    await c.load();
    expect(c.state, isA<LoadError<List<ExerciseInfo>>>());
    await c.load();
    expect(c.state, isA<Loaded<List<ExerciseInfo>>>());
    expect(repo.calls, equals(2));
  });

  test('load() notifies at least twice (loading, then result)', () async {
    final c = ExerciseLibraryController(const StaticExerciseRepository());
    var n = 0;
    c.addListener(() => n++);
    await c.load();
    expect(n, greaterThanOrEqualTo(2));
  });

  test('updateFilter narrows the visible list and notifies', () async {
    final c = ExerciseLibraryController(const StaticExerciseRepository());
    await c.load();
    var n = 0;
    c.addListener(() => n++);
    c.updateFilter((f) => f.copyWith(kind: Kind.yoga));
    expect(n, equals(1));
    expect(c.visible.isNotEmpty, isTrue);
    expect(c.visible.length < kExerciseLibrary.length, isTrue);
    expect(c.visible.every((e) => e.kind == Kind.yoga), isTrue);
  });

  test('clearFilters restores everything', () async {
    final c = ExerciseLibraryController(const StaticExerciseRepository());
    await c.load();
    c.updateFilter((f) => f.copyWith(query: 'plank', level: Level.beginner));
    expect(c.visible.length < kExerciseLibrary.length, isTrue);
    c.clearFilters();
    expect(c.filter.isEmpty, isTrue);
    expect(c.visible.length, equals(kExerciseLibrary.length));
  });

  test('a filter set before loading is applied once data arrives', () async {
    final c = ExerciseLibraryController(const StaticExerciseRepository());
    c.updateFilter((f) => f.copyWith(level: Level.proTitan));
    await c.load();
    expect(c.visible.isNotEmpty, isTrue);
    expect(c.visible.every((e) => e.level == Level.proTitan), isTrue);
  });

  test('no exceptions or notifications after dispose', () async {
    final c = ExerciseLibraryController(const StaticExerciseRepository());
    var n = 0;
    c.addListener(() => n++);
    c.dispose();
    await c.load();
    expect(n, equals(0));
  });

  test('filter object is exposed', () {
    final c = ExerciseLibraryController(const StaticExerciseRepository());
    expect(c.filter, equals(LibraryFilter.empty));
  });
}
