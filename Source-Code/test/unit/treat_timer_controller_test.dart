// ignore: depend_on_referenced_packages
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:train_tail/features/clicker/treat_timer_controller.dart';

void main() {
  test('counts down to zero and fires completion callback', () {
    fakeAsync((async) {
      var completions = 0;
      final timer = TreatTimerController(
        initialSeconds: 3,
        onComplete: () => completions++,
      );
      expect(timer.formattedTime, '00:03');

      timer.start();
      async.elapse(const Duration(seconds: 2));
      expect(timer.remainingSeconds, 1);
      expect(timer.isRunning, isTrue);
      expect(completions, 0);

      async.elapse(const Duration(seconds: 1));
      expect(timer.remainingSeconds, 0);
      expect(timer.isCompleted, isTrue);
      expect(timer.isRunning, isFalse);
      expect(completions, 1);
      timer.dispose();
    });
  });

  test('pause freezes the countdown and resume continues it', () {
    fakeAsync((async) {
      final timer = TreatTimerController(initialSeconds: 10);
      timer.start();
      async.elapse(const Duration(seconds: 4));
      timer.pause();
      async.elapse(const Duration(seconds: 30));
      expect(timer.remainingSeconds, 6);

      timer.resume();
      async.elapse(const Duration(seconds: 6));
      expect(timer.remainingSeconds, 0);
      expect(timer.isCompleted, isTrue);
      timer.dispose();
    });
  });

  test('presets and reset restore timer state', () {
    fakeAsync((async) {
      final timer = TreatTimerController();
      expect(timer.totalSeconds, 5);
      timer.setPreset(15);
      expect(timer.formattedTime, '00:15');
      timer.start();
      async.elapse(const Duration(seconds: 5));
      expect(timer.remainingSeconds, 10);

      timer.reset();
      expect(timer.remainingSeconds, 15);
      expect(timer.isRunning, isFalse);
      expect(timer.isCompleted, isFalse);
      timer.dispose();
    });
  });
}
