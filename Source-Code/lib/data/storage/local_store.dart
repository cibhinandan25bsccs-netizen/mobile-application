import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/auth_account.dart';
import '../models/dog_profile.dart';
import '../models/training_session.dart';
import '../../core/constants/app_constants.dart';

class AppPreferences {
  final String themeMode; // system | light | dark
  final bool clickerSoundEnabled;
  final bool clickerHapticsEnabled;

  const AppPreferences({
    this.themeMode = 'system',
    this.clickerSoundEnabled = true,
    this.clickerHapticsEnabled = true,
  });

  AppPreferences copyWith({
    String? themeMode,
    bool? clickerSoundEnabled,
    bool? clickerHapticsEnabled,
  }) {
    return AppPreferences(
      themeMode: themeMode ?? this.themeMode,
      clickerSoundEnabled: clickerSoundEnabled ?? this.clickerSoundEnabled,
      clickerHapticsEnabled:
          clickerHapticsEnabled ?? this.clickerHapticsEnabled,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode,
        'clickerSoundEnabled': clickerSoundEnabled,
        'clickerHapticsEnabled': clickerHapticsEnabled,
      };

  factory AppPreferences.fromJson(Map<String, dynamic> json) {
    return AppPreferences(
      themeMode: json['themeMode'] as String? ?? 'system',
      clickerSoundEnabled: json['clickerSoundEnabled'] as bool? ?? true,
      clickerHapticsEnabled: json['clickerHapticsEnabled'] as bool? ?? true,
    );
  }
}

class LocalStore {
  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<DogProfile> loadDogProfile() async {
    final p = await _prefs;
    final raw = p.getString(AppConstants.dogProfileKey);
    if (raw == null) return DogProfile.defaultProfile();
    try {
      return DogProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return DogProfile.defaultProfile();
    }
  }

  Future<void> saveDogProfile(DogProfile profile) async {
    final p = await _prefs;
    await p.setString(AppConstants.dogProfileKey, jsonEncode(profile.toJson()));
  }

  Future<Map<String, List<String>>> loadCompletedLessonSteps() async {
    final p = await _prefs;
    final raw = p.getString(AppConstants.completedLessonStepsKey);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map(
        (k, v) => MapEntry(k, List<String>.from(v as List)),
      );
    } catch (_) {
      return {};
    }
  }

  Future<void> saveCompletedLessonSteps(Map<String, List<String>> data) async {
    final p = await _prefs;
    await p.setString(AppConstants.completedLessonStepsKey, jsonEncode(data));
  }

  Future<Map<String, List<String>>> loadCompletedSolverActions() async {
    final p = await _prefs;
    final raw = p.getString(AppConstants.completedSolverActionsKey);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map(
        (k, v) => MapEntry(k, List<String>.from(v as List)),
      );
    } catch (_) {
      return {};
    }
  }

  Future<void> saveCompletedSolverActions(
      Map<String, List<String>> data) async {
    final p = await _prefs;
    await p.setString(
        AppConstants.completedSolverActionsKey, jsonEncode(data));
  }

  Future<List<TrainingSession>> loadSessions() async {
    final p = await _prefs;
    final raw = p.getString(AppConstants.trainingSessionsKey);
    if (raw == null) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => TrainingSession.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveSessions(List<TrainingSession> sessions) async {
    final p = await _prefs;
    final capped = sessions.take(AppConstants.maxRecentSessions).toList();
    await p.setString(AppConstants.trainingSessionsKey,
        jsonEncode(capped.map((e) => e.toJson()).toList()));
  }

  Future<AppPreferences> loadPreferences() async {
    final p = await _prefs;
    final raw = p.getString(AppConstants.preferencesKey);
    if (raw == null) return const AppPreferences();
    try {
      return AppPreferences.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const AppPreferences();
    }
  }

  Future<void> savePreferences(AppPreferences prefs) async {
    final p = await _prefs;
    await p.setString(AppConstants.preferencesKey, jsonEncode(prefs.toJson()));
  }

  Future<void> resetProgress() async {
    final p = await _prefs;
    await p.remove(AppConstants.completedLessonStepsKey);
    await p.remove(AppConstants.completedSolverActionsKey);
    await p.remove(AppConstants.trainingSessionsKey);
  }

  Future<Map<String, AuthAccount>> loadAccounts() async {
    final p = await _prefs;
    final raw = p.getString(AppConstants.accountsKey);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map(
        (email, value) => MapEntry(
          email,
          AuthAccount.fromJson(value as Map<String, dynamic>),
        ),
      );
    } catch (_) {
      return {};
    }
  }

  Future<void> saveAccounts(Map<String, AuthAccount> accounts) async {
    final p = await _prefs;
    await p.setString(
      AppConstants.accountsKey,
      jsonEncode(accounts.map((k, v) => MapEntry(k, v.toJson()))),
    );
  }

  Future<String?> loadSessionEmail() async {
    final p = await _prefs;
    return p.getString(AppConstants.sessionEmailKey);
  }

  Future<void> saveSessionEmail(String? email) async {
    final p = await _prefs;
    if (email == null) {
      await p.remove(AppConstants.sessionEmailKey);
    } else {
      await p.setString(AppConstants.sessionEmailKey, email);
    }
  }
}
