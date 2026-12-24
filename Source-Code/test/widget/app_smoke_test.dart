import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:train_tail/app/app.dart';
import 'package:train_tail/data/models/command_lesson.dart';
import 'package:train_tail/state/train_tail_controller.dart';

Future<TrainTailController> _pumpApp(WidgetTester tester) async {
  final controller = TrainTailController();
  await controller.init();
  await tester.pumpWidget(TrainTailApp(controller: controller));
  await tester.pumpAndSettle();
  return controller;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('renders shell and switches across all four tabs', (tester) async {
    await _pumpApp(tester);

    expect(find.text('Train Tail'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Hi, Your dog!'), findsOneWidget);

    await tester.tap(find.text('Lessons'));
    await tester.pumpAndSettle();
    expect(find.text('Core commands'), findsOneWidget);
    expect(find.text('Sit'), findsWidgets);

    await tester.tap(find.text('Clicker'));
    await tester.pumpAndSettle();
    expect(find.text('CLICK'), findsOneWidget);
    expect(find.text('Treat timer'), findsWidgets);

    await tester.tap(find.text('Solver'));
    await tester.pumpAndSettle();
    expect(find.text('Problem Solver'), findsOneWidget);
    expect(find.text('Puppy Barking & Whining'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Continue next lesson'), findsOneWidget);
  });

  testWidgets('lesson detail checkoff updates stored progress', (tester) async {
    final controller = await _pumpApp(tester);

    await tester.tap(find.text('Lessons'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sit').first);
    await tester.pumpAndSettle();
    expect(find.text('Step 1 · Set up a reward station'), findsOneWidget);

    await tester.tap(find.text('Step 1 · Set up a reward station'));
    await tester.pumpAndSettle();
    expect(controller.isStepComplete(CommandId.sit, 'sit-1'), isTrue);
  });

  testWidgets('clicker increments counter and saves a session', (tester) async {
    final controller = await _pumpApp(tester);

    await tester.tap(find.text('Clicker'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CLICK'));
    await tester.tap(find.text('CLICK'));
    await tester.pumpAndSettle();
    expect(find.text('2 this session'), findsOneWidget);

    await tester.tap(find.text('Save session'));
    await tester.pumpAndSettle();
    expect(controller.sessions.length, 1);
    expect(controller.sessions.first.clicks, 2);
  });

  testWidgets('problem solver stage toggle switches plans', (tester) async {
    final controller = await _pumpApp(tester);

    await tester.tap(find.text('Solver'));
    await tester.pumpAndSettle();
    expect(find.text('Puppy Barking & Whining'), findsOneWidget);

    await tester.tap(find.text('🐕 Rescue dog'));
    await tester.pumpAndSettle();
    expect(controller.profile.stage.name, 'rescue');
    expect(find.text('Rescue Dog Barking & Alarm'), findsOneWidget);
  });

  testWidgets('settings sheet edits dog name and theme mode', (tester) async {
    final controller = await _pumpApp(tester);

    await tester.tap(find.byTooltip('Profile & settings'));
    await tester.pumpAndSettle();
    expect(find.text('Profile & settings'), findsWidgets);

    await tester.enterText(find.byType(TextField).first, 'Buddy');
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save settings'));
    await tester.pumpAndSettle();

    expect(controller.profile.name, 'Buddy');
    expect(controller.themeMode, ThemeMode.dark);
  });
}
