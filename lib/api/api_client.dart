import 'package:dio/dio.dart';
import 'package:dio_practice/api/api_end_point.dart';
import 'package:dio_practice/api/model/common/api_response.dart';
import 'package:dio_practice/res/string.dart';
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
final client = ApiClient.shared;

class ApiClient {
  static final ApiClient shared = ApiClient();


  ApiClient() {
    authDio = _createAuthClient();
    tmdbDio = _createTmdbClient();
  }

  late final Dio authDio;
  late final Dio tmdbDio;

  //  Base client factory 
  Dio _createBaseClient(String baseUrl) {
    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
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
          final apiKey = dotenv.env['API_KEY'] ?? ApiEndPoint.tmdbApiKey;
          options.queryParameters['api_key'] = apiKey;
          // More realistic headers
          options.headers['Accept'] = 'application/json';
          options.headers['User-Agent'] = 'Mozilla/5.0 (Linux; Android 10; Pixel 4) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/81.0.4044.138 Mobile Safari/537.36';
          options.headers['Connection'] = 'keep-alive';
          handler.next(options);
        },
      ),
      _logInterceptor(),
    ]);
    return dio;
  }

  // getApiClient
  // Returns the correct Dio instance based on isAuth flag
  Future<Dio> getApiClient({bool isAuth = false}) async {
    return isAuth ? authDio : tmdbDio;
  }

  //  Central request method 
  // All HTTP calls go through here — services never touch Dio directly
  Future<ApiResponse<T>> request<T>({
    required String url,
    required HttpMethod method,
    Map<String, dynamic>? queryParams,
    dynamic data,
    required T Function(Map<String, dynamic>) fromJson,
    bool isAuth = false,
    String? content = ApiEndPoint.mimeJson,
    CancelToken? cancelToken,
  }) async {
    try {
      final dio = await getApiClient(isAuth: isAuth);
      
      // Use per-request Options instead of modifying global Dio options
      final options = Options(
        headers: content != null ? {'Content-Type': content} : null,
      );

      late Response response;
      switch (method) {
        case HttpMethod.get:
          response = await dio.get(
            url,
            queryParameters: queryParams,
            cancelToken: cancelToken,
            options: options,
          );
          break;
        case HttpMethod.post:
          response = await dio.post(
            url,
            data: data,
            queryParameters: queryParams,
            options: options,
          );
          break;
        case HttpMethod.put:
          response = await dio.put(url, data: data, options: options);
          break;
        case HttpMethod.patch:
          response = await dio.patch(url, data: data, options: options);
          break;
        case HttpMethod.delete:
          response = await dio.delete(url, data: data, options: options);
          break;
      }
      return ApiResponse.fromJson(response.data, fromJson);
    } on DioException catch (e) {
      return catchError(e);
    }
  }

  //  catchError 
  ApiResponse<T> catchError<T>(DioException error) {
    return ApiResponse.error(_getErrorMessage(error));
  }

  String _getErrorMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return AppString.connectionTimeout;
      case DioExceptionType.receiveTimeout:
        return AppString.tooLong;
      case DioExceptionType.sendTimeout:
        return AppString.requestTimeout;
      case DioExceptionType.connectionError:
        return AppString.noInternet;
      case DioExceptionType.badResponse:
        final serverMsg = e.response?.data is Map
            ? e.response?.data['message'] as String?
            : null;
        switch (e.response?.statusCode) {
          case 400:
            return serverMsg ?? AppString.badRequest;
          case 401:
            return serverMsg ?? AppString.invalid;
          case 403:
            return serverMsg ?? AppString.denied;
          case 404:
            return serverMsg ?? AppString.not;
          case 500:
            return serverMsg ?? AppString.serverError;
          default:
            return serverMsg ?? 'Error \${e.response?.statusCode}';
        }
      case DioExceptionType.cancel:
        return AppString.requestCancelled;
      default:
        return AppString.something;
    }
  }

  //  LogInterceptor 
  LogInterceptor _logInterceptor() => LogInterceptor(
    request: true,
    requestHeader: true, // Show headers to debug
    requestBody: true,
    responseBody: true,
    responseHeader: true,
    error: true,
  );
}

enum HttpMethod { get, post, put, delete, patch }
