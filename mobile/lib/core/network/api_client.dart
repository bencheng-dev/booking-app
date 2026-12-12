import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/data/auth_repository.dart';
import '../config/app_config.dart';
import '../storage/token_storage.dart';
import 'auth_interceptor.dart';
import 'session_manager.dart';

Dio _baseDio() => Dio(BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      contentType: Headers.jsonContentType,
    ));

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final sessionManagerProvider = Provider<SessionManager>((ref) {
  // A separate client without the auth interceptor, so a failing refresh can't trigger another refresh.
  final refreshClient = _baseDio();
  final manager = SessionManager(
    storage: ref.watch(tokenStorageProvider),
    refreshCall: (refreshToken) => AuthRepository.refreshWith(refreshClient, refreshToken),
  );
  ref.onDispose(manager.dispose);
  return manager;
});

/// The HTTP client every repository uses.
final dioProvider = Provider<Dio>((ref) {
  final dio = _baseDio();
  dio.interceptors.add(AuthInterceptor(dio: dio, session: ref.watch(sessionManagerProvider)));
  return dio;
});
