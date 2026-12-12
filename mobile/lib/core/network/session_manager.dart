import 'dart:async';

import '../../features/auth/domain/auth_models.dart';
import '../storage/token_storage.dart';
import 'api_exception.dart';

/// Calls the backend's refresh endpoint. Injected so tests can replace it.
typedef RefreshCall = Future<AuthSession> Function(String refreshToken);

/// Single source of truth for "who is logged in", shared by the HTTP layer and the UI.
///
/// Its key job is [refreshAccessToken]. The backend treats a refresh token used twice as stolen and logs the
/// user out everywhere. When several requests get 401 at the same moment, they must therefore share ONE refresh
/// call instead of each sending its own.
class SessionManager {
  SessionManager({required this._storage, required this._refreshCall});

  final TokenStorage _storage;
  final RefreshCall _refreshCall;
  final _changes = StreamController<AuthSession?>.broadcast();

  AuthSession? _current;
  Future<String?>? _refreshInFlight;

  AuthSession? get current => _current;

  /// Emits whenever the session changes: login, token refresh, logout or expiry.
  Stream<AuthSession?> get changes => _changes.stream;

  Future<AuthSession?> restore() async {
    _current = await _storage.read();
    return _current;
  }

  Future<void> save(AuthSession session) async {
    _current = session;
    await _storage.write(session);
    _changes.add(session);
  }

  Future<void> clear() async {
    _current = null;
    await _storage.clear();
    _changes.add(null);
  }

  /// Returns a fresh access token, or null if the session is over and the user must log in again.
  ///
  /// If a refresh is already running, callers wait for that same one ("single flight").
  Future<String?> refreshAccessToken() {
    return _refreshInFlight ??= _refresh().whenComplete(() => _refreshInFlight = null);
  }

  Future<String?> _refresh() async {
    final session = _current;
    if (session == null) return null;
    try {
      final renewed = await _refreshCall(session.refreshToken);
      await save(renewed);
      return renewed.accessToken;
    } on ApiException catch (e) {
      if (e.isNetworkError) rethrow; // offline: keep the session, the user is not logged out
      await clear(); // refresh token expired or revoked
      return null;
    }
  }

  void dispose() => _changes.close();
}
