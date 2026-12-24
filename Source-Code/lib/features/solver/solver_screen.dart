import 'package:flutter/material.dart';

import '../../app/app.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/dog_profile.dart';
import '../../data/models/problem_plan.dart';
import '../../data/seed/solver_seed.dart';
import '../../state/train_tail_controller.dart';
import 'solver_plan_screen.dart';

class SolverScreen extends StatelessWidget {
  const SolverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TrainTailScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final stage = controller.profile.stage;
    final plans = SolverSeed.forStage(stage);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
            children: [
              Text(
                'Problem Solver',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Practical, force-free plans for the behaviour you are seeing',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              SegmentedButton<DogStage>(
                segments: const [
                  ButtonSegment(
                    value: DogStage.puppy,
                    label: Text('🐶 Puppy'),
                  ),
                  ButtonSegment(
                    value: DogStage.rescue,
                    label: Text('🐕 Rescue dog'),
                  ),
                ],
                selected: <DogStage>{stage},
                onSelectionChanged: (selection) {
                  controller.updateProfile(stage: selection.first);
                },
              ),
              const SizedBox(height: 6),
              Text(
                stage == DogStage.puppy
                    ? 'Puppy plans focus on teething, routines and gentle boundaries.'
                    : 'Rescue plans focus on trust, safety and gradual desensitisation.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SectionHeader(title: 'Choose a behaviour'),
              const SizedBox(height: 6),
              ...plans.map(
                (plan) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _PlanCard(
                    plan: plan,
                    controller: controller,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SolverPlanScreen(
                          problemType: plan.problemType,
                        ),
                      ),
                    ),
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

class _PlanCard extends StatelessWidget {
  final ProblemPlan plan;
  final TrainTailController controller;
  final VoidCallback onTap;

  const _PlanCard({
    required this.plan,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final done = controller.completedActionIds(plan.id).length;
    final progress = controller.solverMastery(plan);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: scheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Text(plan.problemType.icon,
                        style: const TextStyle(fontSize: 24)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                plan.title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const Icon(Icons.chevron_right),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${plan.phases.length} phases · $done/${plan.totalActions} actions done',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                plan.summary,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: scheme.surfaceContainerHighest,
                  color: scheme.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
