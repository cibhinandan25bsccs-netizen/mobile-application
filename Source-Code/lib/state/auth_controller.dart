import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';

import '../core/constants/app_constants.dart';
import '../data/models/auth_account.dart';
import '../data/storage/local_store.dart';

enum AuthStatus { loading, signedOut, signedIn }

/// Raised when sign-up or sign-in input is invalid or credentials do not match.
class AuthFailure implements Exception {
  final String message;

  const AuthFailure(this.message);

  @override
  String toString() => message;
}

/// Offline-first email/password account manager.
///
/// Accounts are stored on this device only. Passwords are never persisted in
/// plain text: each account gets a random salt and a salted SHA-256 hash.
class AuthController extends ChangeNotifier {
  AuthController({LocalStore? store}) : _store = store ?? LocalStore();

  final LocalStore _store;
  static final RegExp _emailPattern =
      RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,}$');

  AuthStatus _status = AuthStatus.loading;
  AuthAccount? _currentAccount;
  Map<String, AuthAccount> _accounts = {};
  bool _initialized = false;

  AuthStatus get status => _status;
  AuthAccount? get currentAccount => _currentAccount;
  String? get email => _currentAccount?.email;
  bool get isSignedIn => _status == AuthStatus.signedIn;

  Future<void> init() async {
    if (_initialized) return;
    final results = await Future.wait([
      _store.loadAccounts(),
      _store.loadSessionEmail(),
    ]);
    _accounts = results[0] as Map<String, AuthAccount>;
    final sessionEmail = results[1] as String?;
    final account = sessionEmail == null ? null : _accounts[sessionEmail];
    if (account == null && sessionEmail != null) {
      await _store.saveSessionEmail(null);
    }
    _currentAccount = account;
    _status = account == null ? AuthStatus.signedOut : AuthStatus.signedIn;
    _initialized = true;
    notifyListeners();
  }

  /// Creates a new account, signs in, and persists the session.
  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = _normalizeEmail(email);
    if (!_emailPattern.hasMatch(normalizedEmail)) {
      throw const AuthFailure('Enter a valid email address.');
    }
    if (password.length < AppConstants.minPasswordLength) {
      throw const AuthFailure(
          'Password must be at least ${AppConstants.minPasswordLength} characters.');
    }
    if (_accounts.containsKey(normalizedEmail)) {
      throw const AuthFailure(
          'An account with this email already exists. Try signing in.');
    }

    final salt = _randomSalt();
    final account = AuthAccount(
      email: normalizedEmail,
      salt: salt,
      passwordHash: _hashPassword(salt, password),
      createdAt: DateTime.now(),
    );
    final updated = Map<String, AuthAccount>.from(_accounts)
      ..[normalizedEmail] = account;
    await _store.saveAccounts(updated);
    await _store.saveSessionEmail(normalizedEmail);
    _accounts = updated;
    _currentAccount = account;
    _status = AuthStatus.signedIn;
    notifyListeners();
  }

  /// Signs in with an existing email/password combination.
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = _normalizeEmail(email);
    if (!_emailPattern.hasMatch(normalizedEmail)) {
      throw const AuthFailure('Enter a valid email address.');
    }
    final account = _accounts[normalizedEmail];
    if (account == null ||
        !_constantTimeEquals(
          account.passwordHash,
          _hashPassword(account.salt, password),
        )) {
      throw const AuthFailure('Incorrect email or password.');
    }
    await _store.saveSessionEmail(normalizedEmail);
    _currentAccount = account;
    _status = AuthStatus.signedIn;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _store.saveSessionEmail(null);
    _currentAccount = null;
    _status = AuthStatus.signedOut;
    notifyListeners();
  }

  String _normalizeEmail(String input) => input.trim().toLowerCase();

  String _randomSalt() {
    final bytes = List<int>.generate(16, (_) => Random.secure().nextInt(256));
    return base64Url.encode(bytes);
  }

  String _hashPassword(String salt, String password) =>
      sha256.convert(utf8.encode('$salt:$password')).toString();

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
