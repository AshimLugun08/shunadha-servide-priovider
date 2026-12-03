import 'package:dio/dio.dart';

/// Normalised, UI-friendly error thrown by the network layer.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.isNetworkError = false});

  final String message;
  final int? statusCode;
  final bool isNetworkError;

  bool get isUnauthorized => statusCode == 401;

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException('The server is taking too long. Please try again.',
            isNetworkError: true);
      case DioExceptionType.connectionError:
        return const ApiException('No internet connection. Check your network.',
            isNetworkError: true);
      case DioExceptionType.cancel:
        return const ApiException('Request cancelled.');
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        final data = e.response?.data;
        final serverMsg = data is Map ? (data['message'] ?? data['error'])?.toString() : null;
        return ApiException(serverMsg ?? _messageForStatus(code), statusCode: code);
      case DioExceptionType.badCertificate:
        return const ApiException('Secure connection failed.');
      default:
        return ApiException(e.message ?? 'Something went wrong. Please try again.');
    }
  }

  static String _messageForStatus(int? code) => switch (code) {
        400 => 'Invalid request.',
        401 => 'Your session has expired. Please log in again.',
        403 => 'You are not allowed to perform this action.',
        404 => 'Requested resource was not found.',
        422 => 'Please check the details you entered.',
        429 => 'Too many attempts. Please wait a moment.',
        _ when (code ?? 0) >= 500 => 'Server error. Please try again later.',
        _ => 'Something went wrong. Please try again.',
      };

  @override
  String toString() => 'ApiException($statusCode): $message';
}
