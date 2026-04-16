import 'package:dio/dio.dart';
import 'package:dio_practice/api/api_end_point.dart';
import 'package:dio_practice/api/model/common/api_response.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/*Service calls request()
↓
getApiClient() picks correct Dio (auth or tmdb)
↓
Interceptors run (add api_key, log request)
↓
HTTP request sent
↓
Response received → converted to ApiResponse<T> via fromJson
↓
Error? → catchError() → human readable message
↓
Returns ApiResponse<T> back to controller*/

// Global instance — import this in services
final client = ApiClient();

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();

  factory ApiClient() => _instance;

  ApiClient._internal() {
    authDio = _createAuthClient();
    tmdbDio = _createTmdbClient();
  }

  late final Dio authDio;
  late final Dio tmdbDio;

  // ── Base client factory ──────────────────────
  Dio _createBaseClient(String baseUrl) {
    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': ApiEndPoint.mimeJson},
      ),
    );
  }

  // Named clients
  Dio _createAuthClient() {
    final dio = _createBaseClient(ApiEndPoint.dummyBaseUrl);
    dio.interceptors.add(_logInterceptor());
    return dio;
  }

  Dio _createTmdbClient() {
    final dio = _createBaseClient(ApiEndPoint.tmdbBaseUrl);
    dio.interceptors.addAll([
      // Injects api_key into every request automatically
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters['api_key'] = dotenv.env['API_KEY'];
          handler.next(options);
        },
      ),
      _logInterceptor(),
    ]);
    return dio;
  }

  // getApiClient
  // Returns the correct Dio instance based on isAuth flag
  // Optionally overrides Content-Type (e.g. for multipart)
  Future<Dio> getApiClient({
    String? content = ApiEndPoint.mimeJson,
    bool isAuth = false,
  }) async {
    final dio = isAuth ? authDio : tmdbDio;
    // Override Content-Type if needed (e.g multipart/form-data)
    if (content != null) {
      dio.options.headers['Content-Type'] = content;
    }
    return dio;
  }

  // ── Central request method ───────────────────
  // All HTTP calls go through here — services never touch Dio directly
  Future<ApiResponse<T>> request<T>({
    required String url,
    required HttpMethod method,
    Map<String, dynamic>? queryParams,
    dynamic data,
    required T Function(Map<String, dynamic>) fromJson,
    bool isAuth = false,
    CancelToken? cancelToken,
  }) async {
    try {
      final dio = await getApiClient(isAuth: isAuth);
      late Response response;
      switch (method) {
        case HttpMethod.get:
          response = await dio.get(
            url,
            queryParameters: queryParams,
            cancelToken: cancelToken,
          );
          break;
        case HttpMethod.post:
          response = await dio.post(
            url,
            data: data,
            queryParameters: queryParams,
          );
          break;
        case HttpMethod.put:
          response = await dio.put(url, data: data);
          break;
        case HttpMethod.patch:
          response = await dio.patch(url, data: data);
          break;
        case HttpMethod.delete:
          response = await dio.delete(url, data: data);
          break;
      }
      return ApiResponse.fromJson(response.data, fromJson);
    } on DioException catch (e) {
      return catchError(e);
    }
  }

  // ── catchError ───────────────────────────────
  ApiResponse<T> catchError<T>(DioException error) {
    return ApiResponse.error(_getErrorMessage(error));
  }

  String _getErrorMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timed out. Check your internet.';
      case DioExceptionType.receiveTimeout:
        return 'Server took too long to respond.';
      case DioExceptionType.sendTimeout:
        return 'Request timed out while sending.';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      case DioExceptionType.badResponse:
        final serverMsg = e.response?.data is Map
            ? e.response?.data['message'] as String?
            : null;
        switch (e.response?.statusCode) {
          case 400:
            return serverMsg ?? 'Bad request.';
          case 401:
            return serverMsg ?? 'Invalid credentials.';
          case 403:
            return serverMsg ?? 'Access denied.';
          case 404:
            return serverMsg ?? 'Not found.';
          case 500:
            return serverMsg ?? 'Server error.';
          default:
            return serverMsg ?? 'Error \${e.response?.statusCode}';
        }
      case DioExceptionType.cancel:
        return 'Request cancelled.';
      default:
        return 'Something went wrong.';
    }
  }

  // ── LogInterceptor ───────────────────────────
  LogInterceptor _logInterceptor() => LogInterceptor(
    request: true,
    requestBody: true,
    responseBody: true,
    responseHeader: false,
    requestHeader: false,
    error: true,
  );
}

enum HttpMethod { get, post, put, delete, patch }
