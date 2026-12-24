import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../data/models/command_lesson.dart';
import '../data/models/dog_profile.dart';
import '../data/models/problem_plan.dart';
import '../data/models/training_session.dart';
import '../data/seed/lessons_seed.dart';
import '../data/seed/solver_seed.dart';
import '../data/storage/local_store.dart';

/// Holds all offline-first app state and persists every change via [LocalStore].
class TrainTailController extends ChangeNotifier {
  TrainTailController({LocalStore? store}) : _store = store ?? LocalStore();

  final LocalStore _store;
  bool _initialized = false;

  DogProfile _profile = DogProfile.defaultProfile();
  Map<String, List<String>> _completedLessonSteps = {};
  Map<String, List<String>> _completedSolverActions = {};
  List<TrainingSession> _sessions = [];
  AppPreferences _preferences = const AppPreferences();

  bool get initialized => _initialized;
  DogProfile get profile => _profile;
  AppPreferences get preferences => _preferences;
  List<TrainingSession> get sessions => List.unmodifiable(_sessions);
  Map<String, List<String>> get completedLessonSteps =>
      Map.unmodifiable(_completedLessonSteps);
  Map<String, List<String>> get completedSolverActions =>
      Map.unmodifiable(_completedSolverActions);

  ThemeMode get themeMode => switch (_preferences.themeMode) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

  Future<void> init() async {
    if (_initialized) return;
    final results = await Future.wait([
      _store.loadDogProfile(),
      _store.loadCompletedLessonSteps(),
      _store.loadCompletedSolverActions(),
      _store.loadSessions(),
      _store.loadPreferences(),
    ]);
    _profile = results[0] as DogProfile;
    _completedLessonSteps =
        results[1] as Map<String, List<String>>;
    _completedSolverActions =
        results[2] as Map<String, List<String>>;
    _sessions = results[3] as List<TrainingSession>;
    _preferences = results[4] as AppPreferences;
    _initialized = true;
    notifyListeners();
  }

  // ---------------- Lesson steps & progress ----------------

  Set<String> completedStepIds(CommandId command) =>
      _completedLessonSteps[command.key]?.toSet() ?? <String>{};

  bool isStepComplete(CommandId command, String stepId) =>
      completedStepIds(command).contains(stepId);

  double masteryFor(CommandId command) {
    final total = LessonsSeed.totalStepsFor(command);
    if (total == 0) return 0;
    final completed = completedStepIds(command).length;
    final stepScore = (completed / total).clamp(0.0, 1.0) * 0.9;
    final practised =
        _sessions.any((session) => session.commandId == command) ? 0.1 : 0.0;
    return (stepScore + practised).clamp(0.0, 1.0);
  }

  double get overallMastery {
    const commands = CommandId.values;
    final total = commands.fold<double>(
      0,
      (sum, command) => sum + masteryFor(command),
    );
    return total / commands.length;
  }

  /// First incomplete lesson, or null when all lessons are finished.
  CommandLesson? get nextLesson {
    for (final lesson in LessonsSeed.lessons) {
      if (completedStepIds(lesson.id).length < lesson.steps.length) {
        return lesson;
      }
    }
    return null;
  }

  Future<void> toggleLessonStep(CommandId command, String stepId) async {
    final updated = Map<String, List<String>>.from(
      _completedLessonSteps.map((k, v) => MapEntry(k, List<String>.from(v))),
    );
    final list = updated[command.key] ?? <String>[];
    if (list.contains(stepId)) {
      list.remove(stepId);
    } else {
      list.add(stepId);
    }
    if (list.isEmpty) {
      updated.remove(command.key);
    } else {
      updated[command.key] = list;
    }
    _completedLessonSteps = updated;
    await _store.saveCompletedLessonSteps(updated);
    notifyListeners();
  }

  // ---------------- Solver checkoffs ----------------

  Set<String> completedActionIds(String planId) =>
      _completedSolverActions[planId]?.toSet() ?? <String>{};

  bool isSolverActionComplete(String planId, String actionKey) =>
      completedActionIds(planId).contains(actionKey);

  double solverMastery(ProblemPlan plan) {
    if (plan.totalActions == 0) return 0;
    return completedActionIds(plan.id).length / plan.totalActions;
  }

  Future<void> toggleSolverAction(String planId, String actionKey) async {
    final updated = Map<String, List<String>>.from(
      _completedSolverActions.map((k, v) => MapEntry(k, List<String>.from(v))),
    );
    final list = updated[planId] ?? <String>[];
    if (list.contains(actionKey)) {
      list.remove(actionKey);
    } else {
      list.add(actionKey);
    }
    if (list.isEmpty) {
      updated.remove(planId);
    } else {
      updated[planId] = list;
    }
    _completedSolverActions = updated;
    await _store.saveCompletedSolverActions(updated);
    notifyListeners();
  }

  // ---------------- Sessions & streak ----------------

  Future<void> logSession({
    required CommandId commandId,
    int clicks = 0,
    int durationSeconds = 0,
    SessionSource source = SessionSource.clicker,
    String? note,
  }) async {
    final session = TrainingSession(
      id: '${DateTime.now().microsecondsSinceEpoch}-${commandId.key}',
      commandId: commandId,
      clicks: clicks,
      durationSeconds: durationSeconds,
      completedAt: DateTime.now(),
      source: source,
      note: note,
    );
    final updated = [session, ..._sessions].take(AppConstants.maxRecentSessions).toList();
    _sessions = updated;
    await _store.saveSessions(updated);
    notifyListeners();
  }

  /// Consecutive calendar days with at least one training session.
  int get streakDays {
    final days = _sessions
        .map((s) => DateTime(s.completedAt.year, s.completedAt.month, s.completedAt.day))
        .toSet();
    if (days.isEmpty) {
      return _completedLessonSteps.isNotEmpty ? 1 : 0;
    }
    var cursor = _today;
    if (!days.contains(cursor)) {
      final yesterday = DateTime(cursor.year, cursor.month, cursor.day - 1);
      if (!days.contains(yesterday)) return 0;
      cursor = yesterday;
    }
    var streak = 0;
    while (days.contains(cursor)) {
      streak++;
      cursor = DateTime(cursor.year, cursor.month, cursor.day - 1);
    }
    return streak;
  }

  int get totalClicks => _sessions.fold(0, (sum, s) => sum + s.clicks);

  int get totalPracticeMinutes =>
      (_sessions.fold<int>(0, (sum, s) => sum + s.durationSeconds) / 60).round();

  // ---------------- Profile & preferences ----------------

  Future<void> updateProfile({
    String? name,
    DogStage? stage,
    int? dailyGoalMinutes,
  }) async {
    final trimmedName = name?.trim();
    _profile = _profile.copyWith(
      name: (trimmedName != null && trimmedName.isNotEmpty) ? trimmedName : null,
      stage: stage,
      dailyGoalMinutes: dailyGoalMinutes,
    );
    await _store.saveDogProfile(_profile);
    notifyListeners();
  }

  Future<void> updatePreferences({
    String? themeMode,
    bool? clickerSoundEnabled,
    bool? clickerHapticsEnabled,
  }) async {
    _preferences = _preferences.copyWith(
      themeMode: themeMode,
      clickerSoundEnabled: clickerSoundEnabled,
      clickerHapticsEnabled: clickerHapticsEnabled,
    );
    await _store.savePreferences(_preferences);
    notifyListeners();
  }

  List<ProblemPlan> get solverPlans => SolverSeed.forStage(_profile.stage);

  Future<void> resetProgress() async {
    _completedLessonSteps = {};
    _completedSolverActions = {};
    _sessions = [];
    await _store.resetProgress();
    notifyListeners();
  }

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }
}
