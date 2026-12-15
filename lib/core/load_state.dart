import 'result.dart';

/// What a screen needs to know about asynchronous data.
sealed class LoadState<T> {
  const LoadState();
}

class Loading<T> extends LoadState<T> {
  const Loading();
}

class Loaded<T> extends LoadState<T> {
  final T value;
  const Loaded(this.value);
}

class LoadError<T> extends LoadState<T> {
  final Failure failure;
  const LoadError(this.failure);
}
