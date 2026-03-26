import 'package:dio/dio.dart';
import 'package:dio_practice/api/api_end_point.dart';

class ApiClient {
  late final Dio authDio;
  late final Dio tmdbDio;

  ApiClient() {
    authDio = _createAuthClient();
    tmdbDio = _createTmdbClient();
  }

  Dio _createBaseClient(String baseUrl) {
    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );

  }
  Dio _createAuthClient() {
    final dio = _createBaseClient(ApiEndPoint.dummyBaseUrl);

    dio.interceptors.add(
      LogInterceptor(
        responseBody: true,
        request: true,
        responseHeader: false,
        requestHeader: false,
        requestBody: true,
        error: true,
      )
    );

    return dio;
  }


  Dio _createTmdbClient() {
    final dio = _createBaseClient(ApiEndPoint.tmdbBaseUrl);

    dio.interceptors.add(
      LogInterceptor(
        responseBody: true,
        request: true,
        responseHeader: false,
        requestHeader: false,
        requestBody: true,
        error: true,
      )
    );

    return dio;
  }

  // ─── Interceptors ───────────────────────────

  InterceptorsWrapper _tmdbAuthInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        options.queryParameters['api_key'] = ApiEndPoint.tmdbApiKey;
        handler.next(options);
      },
    );
  }

  InterceptorsWrapper _loggingInterceptor(String tag) {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        print('[$tag] ${options.method} ${options.uri}');
        handler.next(options);
      },
      onResponse: (response, handler) {
        print('[$tag] ${response.statusCode} ${response.requestOptions.uri}');
        handler.next(response);
      },
      onError: (err, handler) {
        print('[$tag] ERROR ${err.response?.statusCode} ${err.requestOptions.uri}');
        handler.next(err);
      },
    );
  }

  InterceptorsWrapper _errorInterceptor() {
    return InterceptorsWrapper(
      onError: (err, handler) {
        handler.next(err);
      },
    );
  }
}