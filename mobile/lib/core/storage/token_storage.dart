import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../features/auth/domain/auth_models.dart';

/// Keeps the login session in the platform's secure storage (iOS Keychain / Android Keystore-backed storage),
/// not in plain SharedPreferences, because the refresh token is effectively a 14-day password.
class TokenStorage {
  TokenStorage([FlutterSecureStorage? storage]) : _storage = storage ?? const FlutterSecureStorage();

  static const _key = 'auth_session';
  final FlutterSecureStorage _storage;

  Future<AuthSession?> read() async {
    final json = await _storage.read(key: _key);
    if (json == null) return null;
    try {
      return AuthSession.fromJson(jsonDecode(json) as Map<String, dynamic>);
    } on Object {
      await clear(); // stored data from an older app version: just log in again
      return null;
    }
  }

  Future<void> write(AuthSession session) => _storage.write(key: _key, value: jsonEncode(session.toJson()));

  Future<void> clear() => _storage.delete(key: _key);
}
