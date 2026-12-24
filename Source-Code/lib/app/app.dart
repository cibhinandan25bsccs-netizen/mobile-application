import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../features/clicker/clicker_screen.dart';
import '../features/home/home_screen.dart';
import '../features/auth/auth_screen.dart';
import '../features/lessons/lessons_screen.dart';
import '../features/solver/solver_screen.dart';
import '../features/settings/profile_settings_sheet.dart';
import '../state/auth_controller.dart';
import '../state/train_tail_controller.dart';
import 'theme.dart';

/// Provides the authentication controller and rebuilds dependents on changes.
class AuthScope extends InheritedNotifier<AuthController> {
  const AuthScope({
    super.key,
    required AuthController controller,
    required super.child,
  }) : super(notifier: controller);

  static AuthController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AuthScope>();
    assert(scope != null, 'No AuthScope found in context');
    return scope!.notifier!;
  }
}

/// Provides the controller to the widget tree and rebuilds dependents on changes.
class TrainTailScope extends InheritedNotifier<TrainTailController> {
  const TrainTailScope({
    super.key,
    required TrainTailController controller,
    required super.child,
  }) : super(notifier: controller);

  static TrainTailController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TrainTailScope>();
    assert(scope != null, 'No TrainTailScope found in context');
    return scope!.notifier!;
  }
}

class TrainTailApp extends StatelessWidget {
  final TrainTailController controller;
  final AuthController authController;

  const TrainTailApp({
    super.key,
    required this.controller,
    required this.authController,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return ListenableBuilder(
          listenable: authController,
          builder: (context, __) {
            return AuthScope(
              controller: authController,
              child: TrainTailScope(
                controller: controller,
                child: MaterialApp(
                  // Recreate the Navigator when auth state flips so the gate
                  // replaces the active route instead of leaving a stale one.
                  key: ValueKey<bool>(authController.isSignedIn),
                  title: AppConstants.appName,
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.light(),
                  darkTheme: AppTheme.dark(),
                  themeMode: controller.themeMode,
                  home: authController.isSignedIn
                      ? const MainShell()
                      : AuthScreen(authController: authController),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _destinations = [
    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Lessons'),
    NavigationDestination(icon: Icon(Icons.radio_button_checked_outlined), selectedIcon: Icon(Icons.radio_button_checked), label: 'Clicker'),
    NavigationDestination(icon: Icon(Icons.psychology_outlined), selectedIcon: Icon(Icons.psychology), label: 'Solver'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: _index,
          children: [
            HomeScreen(
              onNavigateTab: (index) => setState(() => _index = index),
              onOpenSettings: _openSettings,
            ),
            const LessonsScreen(),
            const ClickerScreen(),
            const SolverScreen(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: _destinations,
      ),
    );
  }

  void _openSettings() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const ProfileSettingsSheet(),
    );
  }
}
