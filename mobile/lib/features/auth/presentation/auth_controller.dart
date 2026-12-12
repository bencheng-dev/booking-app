import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/notifications/reminder_service.dart';
import '../data/auth_repository.dart';
import '../domain/auth_models.dart';

/// The logged-in session (null = logged out). The router watches this to decide which screens are allowed.
final authControllerProvider = AsyncNotifierProvider<AuthController, AuthSession?>(AuthController.new);

class AuthController extends AsyncNotifier<AuthSession?> {
  @override
  Future<AuthSession?> build() async {
    final manager = ref.watch(sessionManagerProvider);
    // Also reacts to changes made outside this class, e.g. the HTTP layer clearing an expired session.
    final subscription = manager.changes.listen((session) => state = AsyncData(session));
    ref.onDispose(subscription.cancel);
    return manager.restore();
  }

  Future<void> login(String email, String password) async {
    final session = await ref.read(authRepositoryProvider).login(email.trim(), password);
    await ref.read(sessionManagerProvider).save(session);
  }

  Future<void> register({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
    required String locale,
  }) async {
    final session = await ref.read(authRepositoryProvider).register(
          email: email.trim(),
          password: password,
          displayName: displayName.trim(),
          role: role,
          locale: locale,
        );
    await ref.read(sessionManagerProvider).save(session);
  }

  Future<void> logout() async {
    final manager = ref.read(sessionManagerProvider);
    final refreshToken = manager.current?.refreshToken;
    if (refreshToken != null) {
      try {
        await ref.read(authRepositoryProvider).logout(refreshToken);
      } on Object {
        // Logging out locally must work even when offline.
      }
    }
    await ref.read(reminderSchedulerProvider).cancelAll();
    await manager.clear();
  }
}
