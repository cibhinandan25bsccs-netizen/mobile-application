import 'package:flutter/foundation.dart';

/// A locally stored Train Tail account identified by an email address.
/// Only a salted SHA-256 password hash is persisted, never the raw password.
@immutable
class AuthAccount {
  final String email;
  final String salt;
  final String passwordHash;
  final DateTime createdAt;

  const AuthAccount({
    required this.email,
    required this.salt,
    required this.passwordHash,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'salt': salt,
        'passwordHash': passwordHash,
        'createdAt': createdAt.toIso8601String(),
      };

  factory AuthAccount.fromJson(Map<String, dynamic> json) => AuthAccount(
        email: json['email'] as String,
        salt: json['salt'] as String,
        passwordHash: json['passwordHash'] as String,
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
      );
}
