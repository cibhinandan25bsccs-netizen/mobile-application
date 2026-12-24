import 'package:flutter/material.dart';

import '../../app/app.dart';
import '../../data/models/dog_profile.dart';

/// Editable dog profile, appearance and clicker feedback preferences.
class ProfileSettingsSheet extends StatefulWidget {
  const ProfileSettingsSheet({super.key});

  @override
  State<ProfileSettingsSheet> createState() => _ProfileSettingsSheetState();
}

class _ProfileSettingsSheetState extends State<ProfileSettingsSheet> {
  late final TextEditingController _nameController;
  late DogStage _stage;
  late int _goalMinutes;
  late String _themeMode;
  late bool _sound;
  late bool _haptics;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final controller = TrainTailScope.of(context);
    _nameController.text = controller.profile.name;
    _stage = controller.profile.stage;
    _goalMinutes = controller.profile.dailyGoalMinutes;
    _themeMode = controller.preferences.themeMode;
    _sound = controller.preferences.clickerSoundEnabled;
    _haptics = controller.preferences.clickerHapticsEnabled;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final controller = TrainTailScope.of(context);
    await controller.updateProfile(
      name: _nameController.text,
      stage: _stage,
      dailyGoalMinutes: _goalMinutes,
    );
    await controller.updatePreferences(
      themeMode: _themeMode,
      clickerSoundEnabled: _sound,
      clickerHapticsEnabled: _haptics,
    );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _confirmReset() async {
    final controller = TrainTailScope.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset all progress?'),
        content: const Text(
          'This clears completed steps, solver checkoffs and practice sessions. Your profile and preferences stay.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.resetProgress();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Training progress reset.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Profile & settings',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Dog name',
                  prefixIcon: Icon(Icons.pets),
                ),
              ),
              const SizedBox(height: 16),
              Text('Stage', style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              SegmentedButton<DogStage>(
                segments: const [
                  ButtonSegment(value: DogStage.puppy, label: Text('🐶 Puppy')),
                  ButtonSegment(
                      value: DogStage.rescue, label: Text('🐕 Rescue dog')),
                ],
                selected: <DogStage>{_stage},
                onSelectionChanged: (value) =>
                    setState(() => _stage = value.first),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Daily training goal',
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  Text(
                    '$_goalMinutes min',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Slider(
                value: _goalMinutes.toDouble(),
                min: 5,
                max: 30,
                divisions: 5,
                label: '$_goalMinutes min',
                onChanged: (value) =>
                    setState(() => _goalMinutes = value.round()),
              ),
              const Divider(height: 24),
              Text('Appearance', style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'system', label: Text('System')),
                  ButtonSegment(value: 'light', label: Text('Light')),
                  ButtonSegment(value: 'dark', label: Text('Dark')),
                ],
                selected: <String>{_themeMode},
                onSelectionChanged: (value) =>
                    setState(() => _themeMode = value.first),
              ),
              const Divider(height: 24),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Clicker sound'),
                subtitle: const Text('Play a click tone on each tap'),
                value: _sound,
                onChanged: (value) => setState(() => _sound = value),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Haptic feedback'),
                subtitle: const Text('Vibrate on clicks and timer alerts'),
                value: _haptics,
                onChanged: (value) => setState(() => _haptics = value),
              ),
              const Divider(height: 24),
              _AccountSection(
                email: AuthScope.of(context).email,
                onSignOut: () => AuthScope.of(context).signOut(),
              ),
              const Divider(height: 20),
              FilledButton(
                onPressed: _save,
                child: const Text('Save settings'),
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton.icon(
                  onPressed: _confirmReset,
                  icon: Icon(Icons.delete_outline, color: scheme.error),
                  label: Text(
                    'Reset training progress',
                    style: TextStyle(color: scheme.error),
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

class _AccountSection extends StatelessWidget {
  final String? email;
  final VoidCallback onSignOut;

  const _AccountSection({required this.email, required this.onSignOut});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Account', style: theme.textTheme.titleSmall),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(Icons.account_circle_outlined,
                size: 20, color: scheme.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                email ?? 'Not signed in',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onSignOut,
              icon: const Icon(Icons.logout, size: 18),
              label: const Text('Sign out'),
            ),
          ],
        ),
      ],
    );
  }
}
