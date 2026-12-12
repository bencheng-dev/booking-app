import 'package:dio/dio.dart';

import 'session_manager.dart';

/// Adds the access token to every request, and on 401 refreshes it once and retries the request.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({required this._dio, required this._session});

  /// Set on requests that must not carry a token or trigger a refresh (login, register, refresh itself).
  static const skipAuth = 'skipAuth';
  static const _retried = 'authRetried';

  final Dio _dio;
  final SessionManager _session;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _session.current?.accessToken;
    if (token != null && options.extra[skipAuth] != true) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final options = err.requestOptions;
    final canRetry =
        err.response?.statusCode == 401 &&
        options.extra[skipAuth] != true &&
        options.extra[_retried] != true &&
        _session.current != null;
    if (!canRetry) return handler.next(err);

    try {
      final sentToken = (options.headers['Authorization'] as String?)?.replaceFirst('Bearer ', '');
      final currentToken = _session.current?.accessToken;
      // If another request already refreshed while this one was in flight, just retry with the new token.
      final token = (currentToken != null && currentToken != sentToken)
          ? currentToken
          : await _session.refreshAccessToken();
      if (token == null) return handler.next(err); // session over: the UI goes back to login

      options.headers['Authorization'] = 'Bearer $token';
      options.extra[_retried] = true;
      handler.resolve(await _dio.fetch<dynamic>(options));
    } on DioException catch (e) {
      handler.next(e);
    } on Object {
      handler.next(err);
    }
  }
}
