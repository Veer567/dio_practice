import 'package:dio/dio.dart';
import 'package:dio_practice/api/api_client.dart';
import 'package:dio_practice/api/api_end_point.dart';
import 'package:dio_practice/api/model/common/ApiResponse.dart';
import 'package:dio_practice/api/model/request/login/login_request.dart';
import 'package:dio_practice/api/model/response/login/login_response.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  // Uses the global ApiClient singleton
  final _client = client;


  //* Api Call
  Future<ApiResponse<LoginResponse>> login(LoginRequest request) {
    return _client.request<LoginResponse>(
      url: ApiEndPoint.login,
      method: HttpMethod.post,
      data: request.toJson(),
      isAuth: true,
      fromJson: (json) => LoginResponse.fromJson(json),
    );
  }

}