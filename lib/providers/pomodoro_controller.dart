import 'dart:async';
import 'package:flutter/foundation.dart';

class PomodoroController extends ChangeNotifier {
  Timer? _timer;
  int remainingSeconds = 25 * 60;
  bool isRunning = false;
  bool isBreak = false;

  void configure({required int focusMinutes, required int breakMinutes}) {
    final next = (isBreak ? breakMinutes : focusMinutes) * 60;
    if (!isRunning && remainingSeconds != next) {
      remainingSeconds = next;
      notifyListeners();
    }
  }

  void start({required int focusMinutes, required int breakMinutes, required VoidCallback onComplete}) {
    if (isRunning) return;
    if (remainingSeconds <= 0) remainingSeconds = (isBreak ? breakMinutes : focusMinutes) * 60;
    isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds <= 1) {
        timer.cancel();
        isRunning = false;
        remainingSeconds = 0;
        notifyListeners();
        onComplete();
      } else {
        remainingSeconds--;
        notifyListeners();
      }
    });
    notifyListeners();
  }

  void pause() {
    _timer?.cancel();
    isRunning = false;
    notifyListeners();
  }

  void reset(int minutes) {
    _timer?.cancel();
    isRunning = false;
    remainingSeconds = minutes * 60;
    notifyListeners();
  }

  void switchMode({required bool breakMode, required int minutes}) {
    _timer?.cancel();
    isRunning = false;
    isBreak = breakMode;
    remainingSeconds = minutes * 60;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
