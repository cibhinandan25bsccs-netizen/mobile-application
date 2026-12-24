import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:train_tail/data/models/command_lesson.dart';
import 'package:train_tail/data/models/dog_profile.dart';
import 'package:train_tail/data/models/problem_plan.dart';
import 'package:train_tail/data/models/training_session.dart';
import 'package:train_tail/data/seed/lessons_seed.dart';
import 'package:train_tail/data/seed/solver_seed.dart';
import 'package:train_tail/data/storage/local_store.dart';
import 'package:train_tail/state/train_tail_controller.dart';

class _MemoryStore extends LocalStore {
  List<TrainingSession> sessions = [];

  @override
  Future<List<TrainingSession>> loadSessions() async => sessions;

  @override
  Future<void> saveSessions(List<TrainingSession> value) async =>
      sessions = value;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('initial state uses default profile and zero mastery', () async {
    final controller = TrainTailController();
    await controller.init();

    expect(controller.profile.name, 'Your dog');
    expect(controller.profile.stage, DogStage.puppy);
    expect(controller.overallMastery, 0);
    expect(controller.streakDays, 0);
    expect(controller.sessions, isEmpty);
  });

  test('lesson step checkoffs persist and contribute to command mastery', () async {
    final controller = TrainTailController();
    await controller.init();

    await controller.toggleLessonStep(CommandId.sit, 'sit-1');
    expect(controller.isStepComplete(CommandId.sit, 'sit-1'), isTrue);
    expect(controller.masteryFor(CommandId.sit), closeTo(0.18, 0.001));

    final reloaded = TrainTailController();
    await reloaded.init();
    expect(reloaded.isStepComplete(CommandId.sit, 'sit-1'), isTrue);

    await controller.toggleLessonStep(CommandId.sit, 'sit-1');
    expect(controller.isStepComplete(CommandId.sit, 'sit-1'), isFalse);
  });

  test('logging a session adds practice bonus and builds streak', () async {
    final controller = TrainTailController();
    await controller.init();

    await controller.logSession(
      commandId: CommandId.recall,
      clicks: 6,
      durationSeconds: 120,
      source: SessionSource.clicker,
    );
    expect(controller.sessions.length, 1);
    expect(controller.totalClicks, 6);
    expect(controller.streakDays, 1);
    expect(controller.masteryFor(CommandId.recall), closeTo(0.1, 0.001));
  });

  test('streak counts consecutive days ending today or yesterday', () async {
    final store = _MemoryStore();
    final now = DateTime.now();
    store.sessions = [
      TrainingSession(
        id: '1',
        commandId: CommandId.sit,
        clicks: 1,
        durationSeconds: 30,
        completedAt: DateTime(now.year, now.month, now.day - 2),
        source: SessionSource.lesson,
      ),
      TrainingSession(
        id: '2',
        commandId: CommandId.stay,
        clicks: 2,
        durationSeconds: 60,
        completedAt: DateTime(now.year, now.month, now.day - 1),
        source: SessionSource.lesson,
      ),
    ];
    final controller = TrainTailController(store: store);
    await controller.init();
    expect(controller.streakDays, 2);

    await controller.logSession(commandId: CommandId.recall);
    expect(controller.streakDays, 3);
  });

  test('solver checkoffs persist per plan', () async {
    final controller = TrainTailController();
    await controller.init();
    final plan = SolverSeed.planFor(ProblemType.barking, DogStage.puppy);
    final key = SolverSeed.actionKey(plan.id, plan.phases.first.id, 0);

    await controller.toggleSolverAction(plan.id, key);
    expect(controller.isSolverActionComplete(plan.id, key), isTrue);
    expect(controller.solverMastery(plan), closeTo(1 / plan.totalActions, 0.001));

    final reloaded = TrainTailController();
    await reloaded.init();
    expect(reloaded.isSolverActionComplete(plan.id, key), isTrue);
  });

  test('full lesson steps plus a session reach 100 percent mastery', () async {
    final controller = TrainTailController();
    await controller.init();
    for (final step in LessonsSeed.forCommand(CommandId.sit).steps) {
      await controller.toggleLessonStep(CommandId.sit, step.id);
    }
    await controller.logSession(
      commandId: CommandId.sit,
      source: SessionSource.lesson,
    );
    expect(controller.masteryFor(CommandId.sit), 1.0);
  });

  test('resetProgress clears steps, solver actions and sessions', () async {
    final controller = TrainTailController();
    await controller.init();
    await controller.toggleLessonStep(CommandId.sit, 'sit-1');
    await controller.logSession(commandId: CommandId.sit);
    await controller.resetProgress();

    expect(controller.completedLessonSteps, isEmpty);
    expect(controller.sessions, isEmpty);
    expect(controller.completedSolverActions, isEmpty);
  });

  test('profile and preferences persist across controller instances', () async {
    final controller = TrainTailController();
    await controller.init();

    await controller.updateProfile(
      name: 'Buddy',
      stage: DogStage.rescue,
      dailyGoalMinutes: 15,
    );
    await controller.updatePreferences(
      themeMode: 'dark',
      clickerSoundEnabled: false,
      clickerHapticsEnabled: false,
    );

    final reloaded = TrainTailController();
    await reloaded.init();
    expect(reloaded.profile.name, 'Buddy');
    expect(reloaded.profile.stage, DogStage.rescue);
    expect(reloaded.profile.dailyGoalMinutes, 15);
    expect(reloaded.themeMode, ThemeMode.dark);
    expect(reloaded.preferences.clickerSoundEnabled, isFalse);
    expect(reloaded.solverPlans.every((p) => p.stage == 'rescue'), isTrue);
  });
}
