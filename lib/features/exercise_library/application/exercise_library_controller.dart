import '../../../core/load_state.dart';
import '../../../core/notifier.dart';
import '../../../core/result.dart';
import '../data/exercise_repository.dart';
import '../domain/exercise_models.dart';
import '../domain/library_filter.dart';

/// Holds the Exercise Library screen state: loading status, the active
/// filter, and the resulting visible list. Pure Dart, so it is fully
/// unit-tested without a device or widget tester.
class ExerciseLibraryController extends Notifier {
  ExerciseLibraryController(this._repository);

  final ExerciseRepository _repository;

  LoadState<List<ExerciseInfo>> _state = const Loading();
  LibraryFilter _filter = LibraryFilter.empty;
  List<ExerciseInfo> _visible = const [];

  LoadState<List<ExerciseInfo>> get state => _state;
  LibraryFilter get filter => _filter;

  /// Exercises matching the current filter (empty unless loaded).
  List<ExerciseInfo> get visible => _visible;

  int get totalCount {
    final s = _state;
    return s is Loaded<List<ExerciseInfo>> ? s.value.length : 0;
  }

  /// Loads (or reloads) the exercises. Never throws; failures become a
  /// [LoadError] state the screen can show with a retry button.
  Future<void> load() async {
    _state = const Loading();
    _visible = const [];
    notifyListeners();
    try {
      final result = await _repository.loadAll();
      _state = result.when<LoadState<List<ExerciseInfo>>>(
        ok: (list) => Loaded(list),
        err: (failure) => LoadError(failure),
      );
    } catch (e) {
      _state = LoadError(const Failure('Could not load exercises.'));
    }
    _recompute();
    notifyListeners();
  }

  void updateFilter(LibraryFilter Function(LibraryFilter current) change) {
    _filter = change(_filter);
    _recompute();
    notifyListeners();
  }

  void clearFilters() => updateFilter((_) => LibraryFilter.empty);

  void _recompute() {
    final s = _state;
    _visible = s is Loaded<List<ExerciseInfo>> ? _filter.apply(s.value) : const [];
  }
}
