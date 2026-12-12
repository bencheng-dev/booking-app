import 'dart:async';

import 'package:booking_app/core/network/api_exception.dart';
import 'package:booking_app/core/network/session_manager.dart';
import 'package:booking_app/features/auth/domain/auth_models.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';

void main() {
  late MemoryTokenStorage storage;

  setUp(() => storage = MemoryTokenStorage(session()));

  test('requests that need a refresh at the same time share ONE refresh call', () async {
    var calls = 0;
    final gate = Completer<void>();
    final manager = SessionManager(
      storage: storage,
      refreshCall: (refreshToken) async {
        calls++;
        await gate.future; // keep the first refresh "in flight" while the others arrive
        return session(access: 'access-2', refresh: 'refresh-2');
      },
    );
    await manager.restore();

    final results = [manager.refreshAccessToken(), manager.refreshAccessToken(), manager.refreshAccessToken()];
    gate.complete();

    expect(await Future.wait(results), ['access-2', 'access-2', 'access-2']);
    expect(calls, 1, reason: 'the backend revokes everything if one refresh token is used twice');
    expect(storage.session?.refreshToken, 'refresh-2');
  });

  test('a later refresh after the first finished makes a new call', () async {
    var calls = 0;
    final manager = SessionManager(
      storage: storage,
      refreshCall: (_) async => session(access: 'access-${++calls + 1}'),
    );
    await manager.restore();

    expect(await manager.refreshAccessToken(), 'access-2');
    expect(await manager.refreshAccessToken(), 'access-3');
  });

  test('a rejected refresh token ends the session', () async {
    final manager = SessionManager(
      storage: storage,
      refreshCall: (_) async =>
          throw const ApiException(statusCode: 401, code: ErrorCodes.invalidRefreshToken),
    );
    await manager.restore();
    final changes = <AuthSession?>[];
    manager.changes.listen(changes.add);

    expect(await manager.refreshAccessToken(), isNull);
    expect(manager.current, isNull);
    expect(storage.session, isNull);
    await Future<void>.delayed(Duration.zero);
    expect(changes, [null], reason: 'the UI is told, so the router goes back to login');
  });

  test('being offline does NOT log the user out', () async {
    final manager = SessionManager(
      storage: storage,
      refreshCall: (_) async => throw const ApiException(isNetworkError: true),
    );
    await manager.restore();

    await expectLater(manager.refreshAccessToken(), throwsA(isA<ApiException>()));
    expect(manager.current, isNotNull);
  });
}
