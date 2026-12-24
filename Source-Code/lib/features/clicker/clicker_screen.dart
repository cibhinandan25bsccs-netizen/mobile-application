import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/app.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/progress_ring.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/command_lesson.dart';
import '../../data/models/training_session.dart';
import '../../data/seed/lessons_seed.dart';
import '../../state/train_tail_controller.dart';
import 'treat_timer_controller.dart';

class ClickerScreen extends StatefulWidget {
  final CommandId? initialCommand;

  const ClickerScreen({super.key, this.initialCommand});

  @override
  State<ClickerScreen> createState() => _ClickerScreenState();
}

class _ClickerScreenState extends State<ClickerScreen> {
  late final TreatTimerController _timer;
  CommandId? _selectedCommand;
  int _clickCount = 0;
  DateTime? _sessionStart;
  bool _pulsing = false;

  @override
  void initState() {
    super.initState();
    _selectedCommand = widget.initialCommand;
    _timer = TreatTimerController(
      initialSeconds: AppConstants.defaultTreatTimerSeconds,
      onComplete: _onTimerComplete,
    );
  }

  @override
  void dispose() {
    _timer.dispose();
    super.dispose();
  }

  void _onTimerComplete() {
    final controller = TrainTailScope.of(context);
    if (controller.preferences.clickerSoundEnabled) {
      SystemSound.play(SystemSoundType.alert);
    }
    if (controller.preferences.clickerHapticsEnabled) {
      HapticFeedback.heavyImpact();
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Treat timer done — reward calm behaviour!')),
      );
    }
  }

  void _onClick() {
    final controller = TrainTailScope.of(context);
    if (controller.preferences.clickerSoundEnabled) {
      SystemSound.play(SystemSoundType.click);
    }
    if (controller.preferences.clickerHapticsEnabled) {
      HapticFeedback.mediumImpact();
    }
    setState(() {
      _clickCount++;
      _sessionStart ??= DateTime.now();
      _pulsing = true;
    });
    Future<void>.delayed(const Duration(milliseconds: 140), () {
      if (mounted) setState(() => _pulsing = false);
    });
  }

  Future<void> _saveSession() async {
    if (_clickCount == 0) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tap the clicker at least once first.')),
        );
      }
      return;
    }
    final controller = TrainTailScope.of(context);
    final elapsed = _sessionStart == null
        ? 0
        : DateTime.now().difference(_sessionStart!).inSeconds;
    await controller.logSession(
      commandId: _selectedCommand ?? CommandId.sit,
      clicks: _clickCount,
      durationSeconds: elapsed,
      source: SessionSource.clicker,
      note: _selectedCommand == null ? 'Free practice' : null,
    );
    setState(() {
      _clickCount = 0;
      _sessionStart = null;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Practice session saved!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = TrainTailScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: _timer,
      builder: (context, _) {
        return Scaffold(
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
                children: [
                  Text(
                    'Clicker & Treat Timer',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mark the exact behaviour, then reward within 1–2 seconds',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Command tagger
                  const SectionHeader(
                    title: 'Tag this practice',
                    subtitle: 'Progress is tracked per command',
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('General'),
                        selected: _selectedCommand == null,
                        onSelected: (_) =>
                            setState(() => _selectedCommand = null),
                      ),
                      ...LessonsSeed.lessons.map(
                        (lesson) => ChoiceChip(
                          label: Text('${lesson.id.icon} ${lesson.title}'),
                          selected: _selectedCommand == lesson.id,
                          onSelected: (_) => setState(
                              () => _selectedCommand = lesson.id),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Big tactile clicker pad
                  Center(
                    child: AnimatedScale(
                      scale: _pulsing ? 0.93 : 1.0,
                      duration: const Duration(milliseconds: 120),
                      curve: Curves.easeOut,
                      child: SizedBox(
                        width: 204,
                        height: 204,
                        child: FilledButton(
                          onPressed: _onClick,
                          style: FilledButton.styleFrom(
                            shape: const CircleBorder(),
                            backgroundColor: scheme.primary,
                            foregroundColor: scheme.onPrimary,
                            elevation: 6,
                            shadowColor: scheme.primary.withValues(alpha: 0.35),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.bolt, size: 44),
                              const SizedBox(height: 4),
                              Text(
                                'CLICK',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '$_clickCount this session',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onPrimary
                                      .withValues(alpha: 0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _saveSession,
                          icon: const Icon(Icons.save_outlined),
                          label: const Text('Save session'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      TextButton(
                        onPressed: () => setState(() {
                          _clickCount = 0;
                          _sessionStart = null;
                        }),
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Treat timer
                  const SectionHeader(
                    title: 'Treat timer',
                    subtitle: 'Build duration for stays, settles and calm pauses',
                  ),
                  const SizedBox(height: 6),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          Wrap(
                            spacing: 8,
                            children: AppConstants.treatTimerPresetsSeconds.map(
                              (seconds) => ChoiceChip(
                                label: Text('${seconds}s'),
                                selected: _timer.totalSeconds == seconds,
                                onSelected: (_) => _timer.setPreset(seconds),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          ProgressRing(
                            progress: _timer.progress,
                            size: 124,
                            strokeWidth: 10,
                            color: _timer.isCompleted
                                ? scheme.tertiary
                                : scheme.secondary,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _timer.formattedTime,
                                  style: theme.textTheme.headlineMedium
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  _timer.isCompleted
                                      ? 'Treat time!'
                                      : (_timer.isRunning ? 'Counting' : 'Ready'),
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton.filledTonal(
                                tooltip: 'Subtract 5 seconds',
                                onPressed: () => _timer.setPreset(
                                  (_timer.totalSeconds - 5).clamp(1, 300),
                                ),
                                icon: const Icon(Icons.remove),
                              ),
                              const SizedBox(width: 12),
                              FilledButton.icon(
                                onPressed: _timer.toggle,
                                icon: Icon(_timer.isRunning
                                    ? Icons.pause
                                    : Icons.play_arrow),
                                label: Text(_timer.isRunning
                                    ? 'Pause'
                                    : (_timer.remainingSeconds <
                                            _timer.totalSeconds
                                        ? 'Resume'
                                        : 'Start')),
                              ),
                              const SizedBox(width: 12),
                              IconButton.filledTonal(
                                tooltip: 'Add 5 seconds',
                                onPressed: () => _timer.setPreset(
                                  (_timer.totalSeconds + 5).clamp(1, 300),
                                ),
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          TextButton.icon(
                            onPressed: () => _timer.reset(),
                            icon: const Icon(Icons.restart_alt),
                            label: const Text('Reset timer'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      'Lifetime clicks logged: ${controller.totalClicks}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
