import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/auth_interceptor.dart';
import '../domain/auth_models.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository(ref.watch(dioProvider)));

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;
  static final _noAuth = Options(extra: {AuthInterceptor.skipAuth: true});

  Future<AuthSession> login(String email, String password) => guardApi(() async {
        final res = await _dio.post<Map<String, dynamic>>('/api/v1/auth/login',
            data: {'email': email, 'password': password}, options: _noAuth);
        return AuthSession.fromJson(res.data!);
      });

  Future<AuthSession> register({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
    required String locale,
  }) =>
      guardApi(() async {
        final res = await _dio.post<Map<String, dynamic>>('/api/v1/auth/register',
            data: {
              'email': email,
              'password': password,
              'displayName': displayName,
              'role': role == UserRole.owner ? 'OWNER' : 'CUSTOMER',
              'locale': locale,
            },
            options: _noAuth);
        return AuthSession.fromJson(res.data!);
      });

  Future<void> logout(String refreshToken) => guardApi(() async {
        await _dio.post<void>('/api/v1/auth/logout', data: {'refreshToken': refreshToken}, options: _noAuth);
      });

  /// Used by [SessionManager] with its own interceptor-free client.
  static Future<AuthSession> refreshWith(Dio dio, String refreshToken) => guardApi(() async {
        final res = await dio.post<Map<String, dynamic>>('/api/v1/auth/refresh', data: {'refreshToken': refreshToken});
        return AuthSession.fromJson(res.data!);
      });
}
