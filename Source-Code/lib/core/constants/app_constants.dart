class AppConstants {
  static const String appName = 'Train Tail';
  static const String appTagline = 'Coach good habits, one cue at a time';

  // Storage keys
  static const String dogProfileKey = 'tt_dog_profile_v1';
  static const String completedLessonStepsKey = 'tt_completed_lesson_steps_v1';
  static const String completedSolverActionsKey = 'tt_completed_solver_actions_v1';
  static const String trainingSessionsKey = 'tt_training_sessions_v1';
  static const String preferencesKey = 'tt_preferences_v1';
  static const String accountsKey = 'tt_accounts_v1';
  static const String sessionEmailKey = 'tt_session_email_v1';

  static const int minPasswordLength = 8;

  static const List<int> treatTimerPresetsSeconds = [3, 5, 10, 15, 30];
  static const int defaultTreatTimerSeconds = 5;
  static const int maxRecentSessions = 20;
}
