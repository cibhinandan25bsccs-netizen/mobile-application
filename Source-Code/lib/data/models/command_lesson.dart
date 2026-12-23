enum CommandId { sit, stay, recall, leashManners }

extension CommandIdX on CommandId {
  String get key => switch (this) {
        CommandId.sit => 'sit',
        CommandId.stay => 'stay',
        CommandId.recall => 'recall',
        CommandId.leashManners => 'leash_manners',
      };

  String get label => switch (this) {
        CommandId.sit => 'Sit',
        CommandId.stay => 'Stay',
        CommandId.recall => 'Recall',
        CommandId.leashManners => 'Leash Manners',
      };

  String get cueWord => switch (this) {
        CommandId.sit => 'Sit',
        CommandId.stay => 'Stay',
        CommandId.recall => 'Come',
        CommandId.leashManners => 'Let\'s go',
      };

  String get icon => switch (this) {
        CommandId.sit => '🪑',
        CommandId.stay => '✋',
        CommandId.recall => '📣',
        CommandId.leashManners => '🦮',
      };

  static CommandId fromKey(String key) {
    return CommandId.values.firstWhere(
      (e) => e.key == key,
      orElse: () => CommandId.sit,
    );
  }
}

class LessonStep {
  final String id;
  final String title;
  final String instruction;
  final String successCriteria;

  const LessonStep({
    required this.id,
    required this.title,
    required this.instruction,
    required this.successCriteria,
  });
}

class CommandLesson {
  final CommandId id;
  final String title;
  final String subtitle;
  final String difficulty;
  final int estimatedMinutes;
  final String cueWord;
  final List<LessonStep> steps;
  final List<String> commonMistakes;
  final List<String> proTips;

  const CommandLesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.difficulty,
    required this.estimatedMinutes,
    required this.cueWord,
    required this.steps,
    required this.commonMistakes,
    required this.proTips,
  });
}
