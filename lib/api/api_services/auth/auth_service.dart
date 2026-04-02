import 'package:dio_practice/api/api_client.dart';
import 'package:dio_practice/api/api_end_point.dart';
import 'package:dio_practice/api/model/common/api_response.dart';
import 'package:dio_practice/api/model/request/login/login_request.dart';
import 'package:dio_practice/api/model/response/login/login_response.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class AuthService {
  // Uses the global ApiClient singleton
  final ApiClient _client = Get.find<ApiClient>();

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