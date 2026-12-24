import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:train_tail/app/app.dart';
import 'package:train_tail/state/auth_controller.dart';
import 'package:train_tail/state/train_tail_controller.dart';

Future<void> _pumpGate(WidgetTester tester, AuthController auth) async {
  final controller = TrainTailController();
  await controller.init();
  await auth.init();
  await tester.pumpWidget(
    TrainTailApp(controller: controller, authController: auth),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('creates an account from the login page and opens the app',
      (tester) async {
    final auth = AuthController();
    await _pumpGate(tester, auth);

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.byKey(const Key('auth-confirm-field')), findsOneWidget);

    await tester.enterText(
        find.byKey(const Key('auth-email-field')), 'newowner@example.com');
    await tester.enterText(
        find.byKey(const Key('auth-password-field')), 'password123');
    await tester.enterText(
        find.byKey(const Key('auth-confirm-field')), 'password123');
    await tester.tap(find.text('Create account').last);
    await tester.pumpAndSettle();

    expect(auth.isSignedIn, isTrue);
    expect(auth.email, 'newowner@example.com');
    expect(find.byType(NavigationBar), findsOneWidget);

    await auth.signOut();
    await tester.pumpAndSettle();
    expect(auth.isSignedIn, isFalse);
    expect(find.text('Create your account'), findsOneWidget);
  });

  testWidgets('shows errors and signs in with existing credentials',
      (tester) async {
    final auth = AuthController();
    await auth.init();
    await auth.signUp(email: 'owner@example.com', password: 'password123');
    await auth.signOut();
    await _pumpGate(tester, auth);

    await tester.tap(find.text('Sign in').first);
    await tester.pumpAndSettle();

    await tester.enterText(
        find.byKey(const Key('auth-email-field')), 'owner@example.com');
    await tester.enterText(
        find.byKey(const Key('auth-password-field')), 'wrongpassword');
    await tester.tap(find.text('Sign in').last);
    await tester.pumpAndSettle();
    expect(find.text('Incorrect email or password.'), findsOneWidget);

    await tester.enterText(
        find.byKey(const Key('auth-password-field')), 'password123');
    await tester.tap(find.text('Sign in').last);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
