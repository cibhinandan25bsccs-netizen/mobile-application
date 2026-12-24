import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:train_tail/data/storage/local_store.dart';
import 'package:train_tail/state/auth_controller.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('creates an account, hashes the password and persists the session',
      () async {
    final auth = AuthController();
    await auth.init();
    expect(auth.status, AuthStatus.signedOut);

    await auth.signUp(email: '  Trainer@Example.com ', password: 'goodboy123');

    expect(auth.isSignedIn, isTrue);
    expect(auth.email, 'trainer@example.com');

    final store = LocalStore();
    final accounts = await store.loadAccounts();
    final account = accounts['trainer@example.com'];
    expect(account, isNotNull);
    expect(account!.passwordHash, isNot('goodboy123'));
    expect(account.salt, isNotEmpty);
    expect(await store.loadSessionEmail(), 'trainer@example.com');
  });

  test('rejects invalid email, short password and duplicate accounts',
      () async {
    final auth = AuthController();
    await auth.init();

    await expectLater(
      auth.signUp(email: 'not-an-email', password: 'password123'),
      throwsA(isA<AuthFailure>()),
    );
    await expectLater(
      auth.signUp(email: 'a@b.com', password: 'short'),
      throwsA(isA<AuthFailure>()),
    );

    await auth.signUp(email: 'a@b.com', password: 'password123');
    await expectLater(
      auth.signUp(email: 'A@B.COM', password: 'anotherpassword'),
      throwsA(isA<AuthFailure>()),
    );
    expect(auth.email, 'a@b.com');
  });

  test('signs out, restores session on init, and rejects wrong passwords',
      () async {
    final auth = AuthController();
    await auth.init();
    await auth.signUp(email: 'owner@example.com', password: 'password123');
    await auth.signOut();
    expect(auth.status, AuthStatus.signedOut);
    expect(auth.email, isNull);

    await expectLater(
      auth.signIn(email: 'owner@example.com', password: 'wrongpassword'),
      throwsA(isA<AuthFailure>()),
    );
    await expectLater(
      auth.signIn(email: 'missing@example.com', password: 'password123'),
      throwsA(isA<AuthFailure>()),
    );

    await auth.signIn(email: 'OWNER@example.com', password: 'password123');
    expect(auth.isSignedIn, isTrue);

    final restored = AuthController();
    await restored.init();
    expect(restored.status, AuthStatus.signedIn);
    expect(restored.email, 'owner@example.com');
  });
}
