import 'package:flutter/material.dart';

import '../../app/app.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/dog_profile.dart';
import '../../data/models/problem_plan.dart';
import '../../data/seed/solver_seed.dart';
import '../../state/train_tail_controller.dart';

class SolverPlanScreen extends StatelessWidget {
  final ProblemType problemType;

  const SolverPlanScreen({super.key, required this.problemType});

  @override
  Widget build(BuildContext context) {
    final controller = TrainTailScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final plan = SolverSeed.planFor(problemType, controller.profile.stage);
    final done = controller.completedActionIds(plan.id).length;
    final progress = controller.solverMastery(plan);
    final percent = (progress * 100).round();

    return Scaffold(
      appBar: AppBar(title: Text(plan.problemType.label)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(plan.problemType.icon,
                              style: const TextStyle(fontSize: 34)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  plan.title,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  '${controller.profile.stage.label} plan · $percent% complete',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        plan.summary,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: scheme.surfaceContainerHighest,
                          color: scheme.secondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$done of ${plan.totalActions} actions checked off',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SectionHeader(title: 'Why it happens'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    plan.whyItHappens,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                ),
              ),
              const SectionHeader(title: 'Do & Don\'t'),
              const SizedBox(height: 4),
              _ChecklistCard(
                title: 'Do',
                items: plan.dos,
                positive: true,
              ),
              const SizedBox(height: 10),
              _ChecklistCard(
                title: 'Avoid',
                items: plan.donts,
                positive: false,
              ),
              const SectionHeader(
                title: 'Action plan',
                subtitle: 'Work through one phase at a time',
              ),
              ...plan.phases.map(
                (phase) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _PhaseCard(
                    phase: phase,
                    plan: plan,
                    controller: controller,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChecklistCard extends StatelessWidget {
  final String title;
  final List<String> items;
  final bool positive;

  const _ChecklistCard({
    required this.title,
    required this.items,
    required this.positive,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final color = positive ? scheme.primary : scheme.error;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(positive ? Icons.check_circle : Icons.block,
                    size: 18, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(positive ? '• ' : '• ',
                        style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                    Expanded(
                      child: Text(
                        item,
                        style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhaseCard extends StatelessWidget {
  final PlanPhase phase;
  final ProblemPlan plan;
  final TrainTailController controller;

  const _PhaseCard({
    required this.phase,
    required this.plan,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    phase.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Chip(
                  visualDensity: VisualDensity.compact,
                  label: Text(phase.durationHint),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ...phase.actions.asMap().entries.map(
                  (entry) {
                    final key = SolverSeed.actionKey(
                        plan.id, phase.id, entry.key);
                    final done = controller.isSolverActionComplete(
                        plan.id, key);
                    return InkWell(
                      onTap: () =>
                          controller.toggleSolverAction(plan.id, key),
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: done,
                              onChanged: (_) =>
                                  controller.toggleSolverAction(plan.id, key),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 11),
                                child: Text(
                                  entry.value,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    height: 1.4,
                                    decoration: done
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: done
                                        ? scheme.onSurfaceVariant
                                        : null,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
          ],
        ),
      ),
    );
  }
}
