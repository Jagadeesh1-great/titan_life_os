import '../../../core/result.dart';
import '../domain/exercise_models.dart';
import 'exercise_library_data.dart';

/// Source of exercises. The UI depends on this interface, so a database or
/// network-backed version can replace the built-in list later without
/// touching any screen.
abstract class ExerciseRepository {
  Future<Result<List<ExerciseInfo>>> loadAll();
}

/// The built-in, fully offline exercise list.
class StaticExerciseRepository implements ExerciseRepository {
  const StaticExerciseRepository();

  @override
  Future<Result<List<ExerciseInfo>>> loadAll() async => Ok(kExerciseLibrary);
}
