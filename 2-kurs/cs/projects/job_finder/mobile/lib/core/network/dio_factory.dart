import 'package:dio/dio.dart';

import '../storage/token_storage.dart';

typedef UnauthorizedCallback = void Function();

/// Barcha so'rovlarga Bearer token qo'shadi; 401 kelsa sessiyani tugatadi.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokens, this._onUnauthorized);

  final TokenStorage _tokens;
  final UnauthorizedCallback _onUnauthorized;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokens.read();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final isAuthCall = err.requestOptions.path.startsWith('/auth/');
    if (err.response?.statusCode == 401 && !isAuthCall) {
      _onUnauthorized();
    }
    handler.next(err);
  }
}

Dio createDio({
  required String baseUrl,
  required TokenStorage tokens,
  required UnauthorizedCallback onUnauthorized,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.add(AuthInterceptor(tokens, onUnauthorized));
  return dio;
}
