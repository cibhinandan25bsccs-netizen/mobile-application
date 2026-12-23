enum ProblemType { barking, chewing, jumpingUp }

extension ProblemTypeX on ProblemType {
  String get key => switch (this) {
        ProblemType.barking => 'barking',
        ProblemType.chewing => 'chewing',
        ProblemType.jumpingUp => 'jumping_up',
      };

  String get label => switch (this) {
        ProblemType.barking => 'Barking',
        ProblemType.chewing => 'Chewing',
        ProblemType.jumpingUp => 'Jumping Up',
      };

  String get icon => switch (this) {
        ProblemType.barking => '🔊',
        ProblemType.chewing => '🦴',
        ProblemType.jumpingUp => '⬆️',
      };

  static ProblemType fromKey(String key) {
    return ProblemType.values.firstWhere(
      (e) => e.key == key,
      orElse: () => ProblemType.barking,
    );
  }
}

class PlanPhase {
  final String id;
  final String title;
  final String durationHint;
  final List<String> actions;

  const PlanPhase({
    required this.id,
    required this.title,
    required this.durationHint,
    required this.actions,
  });
}

class ProblemPlan {
  final String id;
  final ProblemType problemType;
  final String stage; // 'puppy' | 'rescue'
  final String title;
  final String summary;
  final String whyItHappens;
  final List<String> dos;
  final List<String> donts;
  final List<PlanPhase> phases;

  const ProblemPlan({
    required this.id,
    required this.problemType,
    required this.stage,
    required this.title,
    required this.summary,
    required this.whyItHappens,
    required this.dos,
    required this.donts,
    required this.phases,
  });

  int get totalActions => phases.fold(0, (sum, p) => sum + p.actions.length);
}
