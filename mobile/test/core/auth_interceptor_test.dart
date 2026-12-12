import 'dart:convert';
import 'dart:typed_data';

import 'package:booking_app/core/network/api_exception.dart';
import 'package:booking_app/core/network/auth_interceptor.dart';
import 'package:booking_app/core/network/session_manager.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';

/// A fake server: only "access-2" is a valid token.
class FakeServer implements HttpClientAdapter {
  final requests = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final auth = options.headers['Authorization'] as String?;
    requests.add('${options.path} $auth');
    if (auth != 'Bearer access-2') {
      return ResponseBody.fromString(
        jsonEncode({'status': 401, 'code': 'UNAUTHORIZED'}),
        401,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );
    }
    return ResponseBody.fromString(
      jsonEncode({'ok': true}),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late FakeServer server;
  late Dio dio;
  late int refreshCalls;
  late SessionManager manager;

  setUp(() async {
    server = FakeServer();
    refreshCalls = 0;
    manager = SessionManager(
      storage: MemoryTokenStorage(session(access: 'access-1')),
      refreshCall: (_) async {
        refreshCalls++;
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return session(access: 'access-2', refresh: 'refresh-2');
      },
    );
    await manager.restore();
    dio = Dio(BaseOptions(baseUrl: 'http://test'))..httpClientAdapter = server;
    dio.interceptors.add(AuthInterceptor(dio: dio, session: manager));
  });

  test('an expired access token is refreshed and the request retried transparently', () async {
    final res = await dio.get<Map<String, dynamic>>('/api/v1/me');

    expect(res.data, {'ok': true});
    expect(refreshCalls, 1);
    expect(server.requests, ['/api/v1/me Bearer access-1', '/api/v1/me Bearer access-2']);
  });

  test('five requests failing at once trigger a single refresh', () async {
    final results = await Future.wait(List.generate(5, (i) => dio.get<Map<String, dynamic>>('/api/v1/item/$i')));

    expect(results.map((r) => r.statusCode), everyElement(200));
    expect(refreshCalls, 1);
  });

  test('requests marked skipAuth (login, register) carry no token and are never retried', () async {
    final call = dio.post<void>('/api/v1/auth/login', options: Options(extra: {AuthInterceptor.skipAuth: true}));

    await expectLater(call, throwsA(isA<DioException>()));
    expect(refreshCalls, 0);
    expect(server.requests, ['/api/v1/auth/login null']);
  });

  test('if the refresh is rejected, the original 401 reaches the caller and the session ends', () async {
    manager = SessionManager(
      storage: MemoryTokenStorage(session(access: 'access-1')),
      refreshCall: (_) async => throw const ApiException(statusCode: 401, code: ErrorCodes.invalidRefreshToken),
    );
    await manager.restore();
    dio.interceptors
      ..clear()
      ..add(AuthInterceptor(dio: dio, session: manager));

    final error = await guardApi(() => dio.get<void>('/api/v1/me'))
        .then<Object?>((_) => null, onError: (Object e) => e);

    expect(error, isA<ApiException>().having((e) => e.statusCode, 'status', 401));
    expect(manager.current, isNull);
  });
}
