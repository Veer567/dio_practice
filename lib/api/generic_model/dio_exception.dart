import 'package:dio/dio.dart';

class DioExceptionHandler      {
  static String getMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.badResponse:
        switch (e.response?.statusCode) {
          case 401:
            return 'Invalid API key.';
          case 404:
            return 'Resource not found.';
          case 429:
            return 'Too many requests.';
          case 500:
            return 'Server error. Try again later.';
          default:
            return 'Error \${e.response?.statusCode}';
        }
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return 'Connection timed out.';
      case DioExceptionType.cancel:
        return 'Request cancelled.';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      default:
        return 'Unexpected error occurred.';
    }
  }
}
