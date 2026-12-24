import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../state/auth_controller.dart';

enum _AuthMode { signIn, createAccount }

/// Email/password sign-in and account creation screen.
class AuthScreen extends StatefulWidget {
  final AuthController authController;

  const AuthScreen({super.key, required this.authController});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  _AuthMode _mode = _AuthMode.createAccount;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _setMode(_AuthMode mode) {
    if (_mode == mode) return;
    setState(() {
      _mode = mode;
      _error = null;
      _confirmController.clear();
    });
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() => _error = null);

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final isCreate = _mode == _AuthMode.createAccount;

    if (!RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,}$').hasMatch(email)) {
      _showError('Enter a valid email address.');
      return;
    }
    if (password.length < AppConstants.minPasswordLength) {
      _showError(
          'Password must be at least ${AppConstants.minPasswordLength} characters.');
      return;
    }
    if (isCreate && _confirmController.text != password) {
      _showError('Passwords do not match.');
      return;
    }

    setState(() => _busy = true);
    try {
      if (isCreate) {
        await widget.authController.signUp(email: email, password: password);
      } else {
        await widget.authController.signIn(email: email, password: password);
      }
    } on AuthFailure catch (error) {
      if (mounted) _showError(error.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showError(String message) {
    setState(() => _error = message);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isCreate = _mode == _AuthMode.createAccount;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 440,
              minHeight:
                  MediaQuery.of(context).size.height > 620 ? 520 : 0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: scheme.primaryContainer,
                      child: const Text('🐾', style: TextStyle(fontSize: 26)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppConstants.appName,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            AppConstants.appTagline,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          isCreate ? 'Create your account' : 'Welcome back',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isCreate
                              ? 'Set up an email and password to keep your training progress.'
                              : 'Sign in to pick up where your dog left off.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SegmentedButton<_AuthMode>(
                          segments: const [
                            ButtonSegment(
                              value: _AuthMode.signIn,
                              label: Text('Sign in'),
                              icon: Icon(Icons.login),
                            ),
                            ButtonSegment(
                              value: _AuthMode.createAccount,
                              label: Text('Create account'),
                              icon: Icon(Icons.person_add_alt),
                            ),
                          ],
                          selected: <_AuthMode>{_mode},
                          onSelectionChanged: (selection) =>
                              _setMode(selection.first),
                        ),
                        const SizedBox(height: 18),
                        TextField(
                          key: const Key('auth-email-field'),
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autocorrect: false,
                          enableSuggestions: false,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            hintText: 'you@example.com',
                            prefixIcon: Icon(Icons.mail_outline),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          key: const Key('auth-password-field'),
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          textInputAction: isCreate
                              ? TextInputAction.next
                              : TextInputAction.done,
                          onSubmitted: (_) =>
                              isCreate ? null : _submit(),
                          decoration: InputDecoration(
                            labelText: 'Password',
                            hintText:
                                'At least ${AppConstants.minPasswordLength} characters',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              tooltip: _obscurePassword
                                  ? 'Show password'
                                  : 'Hide password',
                              onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword),
                              icon: Icon(_obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined),
                            ),
                          ),
                        ),
                        if (isCreate) ...[
                          const SizedBox(height: 12),
                          TextField(
                            key: const Key('auth-confirm-field'),
                            controller: _confirmController,
                            obscureText: _obscureConfirm,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => _submit(),
                            decoration: InputDecoration(
                              labelText: 'Confirm password',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                tooltip: _obscureConfirm
                                    ? 'Show password'
                                    : 'Hide password',
                                onPressed: () => setState(
                                    () => _obscureConfirm = !_obscureConfirm),
                                icon: Icon(_obscureConfirm
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined),
                              ),
                            ),
                          ),
                        ],
                        if (_error != null) ...[
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: scheme.errorContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.error_outline,
                                    size: 18, color: scheme.onErrorContainer),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _error!,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: scheme.onErrorContainer,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 18),
                        FilledButton(
                          onPressed: _busy ? null : _submit,
                          child: _busy
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2.5),
                                )
                              : Text(isCreate
                                  ? 'Create account'
                                  : 'Sign in'),
                        ),
                        const SizedBox(height: 6),
                        Center(
                          child: TextButton(
                            onPressed: _busy
                                ? null
                                : () => _setMode(isCreate
                                    ? _AuthMode.signIn
                                    : _AuthMode.createAccount),
                            child: Text(isCreate
                                ? 'Already have an account? Sign in'
                                : 'New here? Create an account'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Accounts are stored locally on this device. Your password is saved as a salted hash, not plain text.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
