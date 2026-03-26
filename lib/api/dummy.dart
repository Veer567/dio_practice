import 'package:dio/dio.dart';
import 'api_endpoints.dart';

class ApiClient {
  late final Dio authDio;
  late final Dio tmdbDio;

  ApiClient() {
    authDio = _createAuthClient();
    tmdbDio = _createTmdbClient();
  }

  Dio _createAuthClient() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndPoint.dummyBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.addAll([
      _loggingInterceptor('AUTH'),
      _errorInterceptor(),
    ]);

    return dio;
  }

  Dio _createTmdbClient() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndPoint.tmdbBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.addAll([
      _tmdbAuthInterceptor(),
      _loggingInterceptor('TMDB'),
      _errorInterceptor(),
    ]);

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