import 'package:dio_practice/api/model/response/login/login_response.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {

  static const _keyAccessToken = 'access_token';

  final _storage = const FlutterSecureStorage();

  //* Token Storage
  Future<void> saveToken(LoginResponse data) async {
    await Future.wait([
      _storage.write(key: _keyAccessToken, value: data.accessToken)
    ]);

  }

  //* Read token
  Future<String?> getToken() async {
    return _storage.read(key: _keyAccessToken);
  }

  //* Clear token
  Future<void> clearToken() async {
    return _storage.deleteAll();
  }

  //* Check if user is already logged in
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

}