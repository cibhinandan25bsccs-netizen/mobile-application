enum DogStage { puppy, rescue }

extension DogStageX on DogStage {
  String get label => switch (this) {
        DogStage.puppy => 'Puppy',
        DogStage.rescue => 'Rescue dog',
      };

  String get key => name;

  static DogStage fromKey(String? key) {
    return DogStage.values.firstWhere(
      (e) => e.name == key,
      orElse: () => DogStage.puppy,
    );
  }
}

class DogProfile {
  final String name;
  final DogStage stage;
  final int dailyGoalMinutes;
  final DateTime createdAt;

  const DogProfile({
    required this.name,
    required this.stage,
    required this.dailyGoalMinutes,
    required this.createdAt,
  });

  factory DogProfile.defaultProfile() => DogProfile(
        name: 'Your dog',
        stage: DogStage.puppy,
        dailyGoalMinutes: 10,
        createdAt: DateTime.now(),
      );

  DogProfile copyWith({
    String? name,
    DogStage? stage,
    int? dailyGoalMinutes,
    DateTime? createdAt,
  }) {
    return DogProfile(
      name: name ?? this.name,
      stage: stage ?? this.stage,
      dailyGoalMinutes: dailyGoalMinutes ?? this.dailyGoalMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'stage': stage.key,
        'dailyGoalMinutes': dailyGoalMinutes,
        'createdAt': createdAt.toIso8601String(),
      };

  factory DogProfile.fromJson(Map<String, dynamic> json) {
    return DogProfile(
      name: (json['name'] as String?)?.trim().isNotEmpty == true
          ? json['name'] as String
          : 'Your dog',
      stage: DogStageX.fromKey(json['stage'] as String?),
      dailyGoalMinutes: (json['dailyGoalMinutes'] as num?)?.toInt() ?? 10,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
