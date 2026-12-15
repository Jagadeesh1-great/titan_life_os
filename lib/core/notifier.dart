/// Tiny change-notification base class written in plain Dart (no Flutter
/// import) so controllers built on it can be unit-tested anywhere.
/// Widgets listen through `NotifierBuilder` (lib/core/widgets).
class Notifier {
  final List<void Function()> _listeners = [];
  bool _disposed = false;

  bool get isDisposed => _disposed;

  void addListener(void Function() listener) {
    if (!_disposed) _listeners.add(listener);
  }

  void removeListener(void Function() listener) => _listeners.remove(listener);

  void notifyListeners() {
    if (_disposed) return;
    for (final listener in List.of(_listeners)) {
      listener();
    }
  }

  void dispose() {
    _disposed = true;
    _listeners.clear();
  }
}
