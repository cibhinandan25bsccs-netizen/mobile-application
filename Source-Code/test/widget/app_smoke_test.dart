import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:train_tail/app/app.dart';
import 'package:train_tail/data/models/command_lesson.dart';
import 'package:train_tail/state/auth_controller.dart';
import 'package:train_tail/state/train_tail_controller.dart';

Future<TrainTailController> _pumpApp(WidgetTester tester) async {
  final controller = TrainTailController();
  final auth = AuthController();
  await Future.wait([controller.init(), auth.init()]);
  await auth.signUp(email: 'trainer@example.com', password: 'password123');
  await tester.pumpWidget(
    TrainTailApp(controller: controller, authController: auth),
  );
  await tester.pumpAndSettle();
  return controller;
}

Future<void> _tapTab(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label)),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('renders shell and switches across all four tabs', (tester) async {
    await _pumpApp(tester);

    expect(find.text('Train Tail'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Hi, Your dog!'), findsOneWidget);

    await _tapTab(tester, 'Lessons');
    expect(find.text('Core commands'), findsOneWidget);
    expect(find.text('Sit'), findsWidgets);

    await _tapTab(tester, 'Clicker');
    expect(find.text('CLICK'), findsOneWidget);
    expect(find.text('Tag this practice'), findsOneWidget);

    await _tapTab(tester, 'Solver');
    expect(find.text('Problem Solver'), findsOneWidget);
    expect(find.text('Puppy Barking & Whining'), findsWidgets);

    await _tapTab(tester, 'Home');
    expect(find.text('Continue next lesson'), findsOneWidget);
  });

  testWidgets('lesson detail checkoff updates stored progress', (tester) async {
    final controller = await _pumpApp(tester);

    await _tapTab(tester, 'Lessons');
    await tester.tap(find.text('Sit').first);
    await tester.pumpAndSettle();
    expect(find.text('Step-by-step'), findsOneWidget);

    final stepFinder = find.text('Step 1 · Set up a reward station');
    await tester.scrollUntilVisible(
      stepFinder,
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(stepFinder);
    await tester.pumpAndSettle();
    expect(controller.isStepComplete(CommandId.sit, 'sit-1'), isTrue);
  });

  testWidgets('clicker increments counter and saves a session', (tester) async {
    final controller = await _pumpApp(tester);

    await _tapTab(tester, 'Clicker');
    await tester.tap(find.text('CLICK'));
    await tester.tap(find.text('CLICK'));
    await tester.pumpAndSettle();
    expect(find.text('2 this session'), findsOneWidget);

    final saveFinder = find.text('Save session');
    await tester.ensureVisible(saveFinder);
    await tester.pumpAndSettle();
    await tester.tap(saveFinder);
    await tester.pumpAndSettle();
    expect(controller.sessions.length, 1);
    expect(controller.sessions.first.clicks, 2);
  });

  testWidgets('problem solver stage toggle switches plans', (tester) async {
    final controller = await _pumpApp(tester);

    await _tapTab(tester, 'Solver');
    expect(find.text('Puppy Barking & Whining'), findsWidgets);

    await tester.tap(find.text('🐕 Rescue dog'));
    await tester.pumpAndSettle();
    expect(controller.profile.stage.name, 'rescue');
    expect(find.text('Rescue Dog Barking & Alarm'), findsWidgets);
  });

  testWidgets('settings sheet edits dog name and theme mode', (tester) async {
    final controller = await _pumpApp(tester);

    await tester.tap(find.byTooltip('Profile & settings'));
    await tester.pumpAndSettle();
    expect(find.text('Profile & settings'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Buddy');
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    final saveFinder = find.text('Save settings');
    await tester.ensureVisible(saveFinder);
    await tester.pumpAndSettle();
    await tester.tap(saveFinder);
    await tester.pumpAndSettle();

    expect(controller.profile.name, 'Buddy');
    expect(controller.themeMode, ThemeMode.dark);
  });
}
