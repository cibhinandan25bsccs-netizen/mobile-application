import 'command_lesson.dart';

enum SessionSource { lesson, clicker }

extension SessionSourceX on SessionSource {
  String get key => name;
  static SessionSource fromKey(String? key) {
    return SessionSource.values.firstWhere(
      (e) => e.name == key,
      orElse: () => SessionSource.clicker,
    );
  }
}

class TrainingSession {
  final String id;
  final CommandId commandId;
  final int clicks;
  final int durationSeconds;
  final DateTime completedAt;
  final SessionSource source;
  final String? note;

  const TrainingSession({
    required this.id,
    required this.commandId,
    required this.clicks,
    required this.durationSeconds,
    required this.completedAt,
    required this.source,
    this.note,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'commandId': commandId.key,
        'clicks': clicks,
        'durationSeconds': durationSeconds,
        'completedAt': completedAt.toIso8601String(),
        'source': source.key,
        'note': note,
      };

  factory TrainingSession.fromJson(Map<String, dynamic> json) {
    return TrainingSession(
      id: json['id'] as String? ?? '',
      commandId: CommandIdX.fromKey(json['commandId'] as String? ?? 'sit'),
      clicks: (json['clicks'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.now(),
      source: SessionSourceX.fromKey(json['source'] as String?),
      note: json['note'] as String?,
    );
  }
}
