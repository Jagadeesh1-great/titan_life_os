import 'package:flutter_test/flutter_test.dart';
import 'package:titan_life_os/core/load_state.dart';
import 'package:titan_life_os/core/notifier.dart';
import 'package:titan_life_os/core/result.dart';

void main() {
  group('Result', () {
    test('Ok.when calls ok branch', () {
      const Result<int> r = Ok(5);
      expect(r.when(ok: (v) => 'ok$v', err: (f) => 'err'), equals('ok5'));
    });

    test('Err.when calls err branch', () {
      const Result<int> r = Err(Failure('boom'));
      expect(r.when(ok: (v) => 'ok', err: (f) => f.message), equals('boom'));
    });
  });

  group('LoadState', () {
    test('subtypes are distinguishable', () {
      const LoadState<int> a = Loading();
      const LoadState<int> b = Loaded(1);
      const LoadState<int> c = LoadError(Failure('x'));
      expect(a, isA<Loading<int>>());
      expect(b, isA<Loaded<int>>());
      expect(c, isA<LoadError<int>>());
    });
  });

  group('Notifier', () {
    test('notifies listeners and supports removal', () {
      final n = Notifier();
      var calls = 0;
      void listener() => calls++;
      n.addListener(listener);
      n.notifyListeners();
      expect(calls, equals(1));
      n.removeListener(listener);
      n.notifyListeners();
      expect(calls, equals(1));
    });

    test('does nothing after dispose', () {
      final n = Notifier();
      var calls = 0;
      n.addListener(() => calls++);
      n.dispose();
      n.notifyListeners();
      expect(calls, equals(0));
      expect(n.isDisposed, isTrue);
    });

    test('a listener may remove itself while being notified', () {
      final n = Notifier();
      var calls = 0;
      late void Function() self;
      self = () {
        calls++;
        n.removeListener(self);
      };
      n.addListener(self);
      n.notifyListeners();
      n.notifyListeners();
      expect(calls, equals(1));
    });
  });
}
