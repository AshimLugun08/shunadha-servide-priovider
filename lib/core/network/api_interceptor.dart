import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../services/auth_storage.dart';
import 'api_exception.dart';

/// Injects the Bearer token, logs in debug builds, and handles 401s by
/// clearing the session and notifying the app to redirect to login.
class ApiInterceptor extends QueuedInterceptor {
  ApiInterceptor({required this.authStorage, required this.onUnauthenticated});

  final AuthStorage authStorage;
  final VoidCallback onUnauthenticated;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await authStorage.readToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    options.headers['Accept'] = 'application/json';
    if (kDebugMode) debugPrint('→ ${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('← ${response.statusCode} ${response.requestOptions.uri}');
    }
    handler.next(response);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (kDebugMode) {
      debugPrint('✕ ${err.response?.statusCode} ${err.requestOptions.uri} ${err.message}');
    }
    if (err.response?.statusCode == 401) {
      await authStorage.clear();
      onUnauthenticated();
    }
    handler.next(err.copyWith(error: ApiException.fromDio(err)));
  }
}
