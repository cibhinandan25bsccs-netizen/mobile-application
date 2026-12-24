import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../core/constants/app_constants.dart';

/// Countdown timer used to reward calm behaviour at precise intervals.
class TreatTimerController extends ChangeNotifier {
  TreatTimerController({
    int? initialSeconds,
    void Function()? onComplete,
  })  : _totalSeconds = initialSeconds ?? AppConstants.defaultTreatTimerSeconds,
        _remainingSeconds =
            initialSeconds ?? AppConstants.defaultTreatTimerSeconds,
        _onComplete = onComplete;

  final void Function()? _onComplete;
  Timer? _timer;

  int _totalSeconds;
  int _remainingSeconds;
  bool _isRunning = false;
  bool _isCompleted = false;

  int get totalSeconds => _totalSeconds;
  int get remainingSeconds => _remainingSeconds;
  bool get isRunning => _isRunning;
  bool get isCompleted => _isCompleted;
  double get progress => _totalSeconds == 0
      ? 0
      : _remainingSeconds / _totalSeconds;

  String get formattedTime {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void start() {
    if (_isRunning || _remainingSeconds <= 0) return;
    _isCompleted = false;
    _isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    notifyListeners();
  }

  void pause() {
    if (!_isRunning) return;
    _timer?.cancel();
    _timer = null;
    _isRunning = false;
    notifyListeners();
  }

  void resume() => start();

  void toggle() => _isRunning ? pause() : start();

  void reset({int? seconds}) {
    _timer?.cancel();
    _timer = null;
    _isRunning = false;
    _isCompleted = false;
    if (seconds != null) {
      _totalSeconds = seconds > 0 ? seconds : 1;
    }
    _remainingSeconds = _totalSeconds;
    notifyListeners();
  }

  void setPreset(int seconds) => reset(seconds: seconds);

  void _tick() {
    if (_remainingSeconds <= 1) {
      _timer?.cancel();
      _timer = null;
      _remainingSeconds = 0;
      _isRunning = false;
      _isCompleted = true;
      _onComplete?.call();
    } else {
      _remainingSeconds--;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
