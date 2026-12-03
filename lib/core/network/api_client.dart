import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../services/auth_storage.dart';
import '../constants/app_constants.dart';
import 'api_exception.dart';
import 'api_interceptor.dart';

/// Thin typed wrapper around [Dio]. Every call throws [ApiException] on failure.
class ApiClient {
  ApiClient({
    required AuthStorage authStorage,
    required VoidCallback onUnauthenticated,
    String? baseUrl,
  }) : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl ?? AppConstants.baseUrl,
            connectTimeout: AppConstants.connectTimeout,
            receiveTimeout: AppConstants.receiveTimeout,
            contentType: Headers.jsonContentType,
          ),
        ) {
    _dio.interceptors.add(
      ApiInterceptor(authStorage: authStorage, onUnauthenticated: onUnauthenticated),
    );
  }

  final Dio _dio;

  /// Switch environment at runtime (e.g. from a hidden debug menu).
  void setBaseUrl(String url) => _dio.options.baseUrl = url;

  Future<T> get<T>(String path,
          {Map<String, dynamic>? query, T Function(dynamic json)? parser}) =>
      _send(() => _dio.get(path, queryParameters: query), parser);

  Future<T> post<T>(String path, {Object? data, T Function(dynamic json)? parser}) =>
      _send(() => _dio.post(path, data: data), parser);

  Future<T> put<T>(String path, {Object? data, T Function(dynamic json)? parser}) =>
      _send(() => _dio.put(path, data: data), parser);

  Future<T> patch<T>(String path, {Object? data, T Function(dynamic json)? parser}) =>
      _send(() => _dio.patch(path, data: data), parser);

  Future<T> delete<T>(String path, {T Function(dynamic json)? parser}) =>
      _send(() => _dio.delete(path), parser);

  Future<T> _send<T>(Future<Response> Function() request, T Function(dynamic)? parser) async {
    try {
      final res = await request();
      return parser != null ? parser(res.data) : res.data as T;
    } on DioException catch (e) {
      throw e.error is ApiException ? e.error as ApiException : ApiException.fromDio(e);
    }
  }
}
