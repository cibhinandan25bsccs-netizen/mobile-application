import 'package:flutter/material.dart';

import '../../app/app.dart';
import '../../core/widgets/progress_ring.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/command_lesson.dart';
import '../../data/models/training_session.dart';
import '../../data/seed/lessons_seed.dart';
import '../../features/clicker/clicker_screen.dart';
import '../../state/train_tail_controller.dart';

class LessonDetailScreen extends StatelessWidget {
  final CommandId commandId;

  const LessonDetailScreen({super.key, required this.commandId});

  @override
  Widget build(BuildContext context) {
    final controller = TrainTailScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final lesson = LessonsSeed.forCommand(commandId);
    final completed = controller.completedStepIds(commandId);
    final mastery = controller.masteryFor(commandId);
    final percent = (mastery * 100).round();

    return Scaffold(
      appBar: AppBar(title: Text(lesson.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      ProgressRing(
                        progress: mastery,
                        size: 84,
                        strokeWidth: 8,
                        child: Text(
                          '$percent%',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: scheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${lesson.id.icon}  ${lesson.title}',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              lesson.subtitle,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children: [
                                Chip(
                                  visualDensity: VisualDensity.compact,
                                  label: Text('Cue: "${lesson.cueWord}"'),
                                ),
                                Chip(
                                  visualDensity: VisualDensity.compact,
                                  label: Text(
                                      '${completed.length}/${lesson.steps.length} steps'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              ClickerScreen(initialCommand: commandId),
                        ),
                      ),
                      icon: const Icon(Icons.bolt),
                      label: const Text('Practice in Clicker'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        await controller.logSession(
                          commandId: commandId,
                          clicks: 0,
                          durationSeconds: lesson.estimatedMinutes * 60,
                          source: SessionSource.lesson,
                          note: 'Logged from ${lesson.title} lesson',
                        );
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Practice session logged!')),
                          );
                        }
                      },
                      icon: const Icon(Icons.add_task),
                      label: const Text('Log rep'),
                    ),
                  ),
                ],
              ),
              const SectionHeader(
                title: 'Step-by-step',
                subtitle: 'Tap a step once your dog succeeds',
              ),
              ...lesson.steps.asMap().entries.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _StepCard(
                        number: entry.key + 1,
                        step: entry.value,
                        done: completed.contains(entry.value.id),
                        onToggle: () => controller.toggleLessonStep(
                            commandId, entry.value.id),
                      ),
                    ),
                  ),
              const SectionHeader(
                title: 'Common mistakes',
                subtitle: 'Small adjustments make big differences',
              ),
              ...lesson.commonMistakes.map(
                (item) => _BulletRow(
                  icon: Icons.warning_amber_rounded,
                  color: scheme.error,
                  text: item,
                ),
              ),
              const SectionHeader(title: 'Coach pro tips'),
              ...lesson.proTips.map(
                (item) => _BulletRow(
                  icon: Icons.lightbulb_outline,
                  color: scheme.tertiary,
                  text: item,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final int number;
  final LessonStep step;
  final bool done;
  final VoidCallback onToggle;

  const _StepCard({
    required this.number,
    required this.step,
    required this.done,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: done,
                onChanged: (_) => onToggle(),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Step $number · ${step.title}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        decoration: done ? TextDecoration.lineThrough : null,
                        color: done ? scheme.onSurfaceVariant : null,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      step.instruction,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 7),
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.task_alt,
                              size: 16, color: scheme.onPrimaryContainer),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Success: ${step.successCriteria}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BulletRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  const _BulletRow({
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
