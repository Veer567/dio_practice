import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../api/model/response/login/login_response.dart';

class SecureStorage {
  static const _keyAccessToken = 'access_token';

  // static const _keyFirebaseUID = 'firebase_uid';

  static final _storage = const FlutterSecureStorage();

  //* Token Storage
  static Future<void> saveToken(LoginResponse data) async {
    return await _storage.write(key: _keyAccessToken, value: data.accessToken);
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: _keyAccessToken);
  }

  //* Clear ALL storage (both token + firebase uid)
  static Future<void> clearToken() async {
    return _storage.deleteAll();
  }

  //* Check if user is already logged in (token OR firebase)
  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    // final uid = await getFirebaseUID();
    return (token != null && token.isNotEmpty);
    // (uid != null && uid.isNotEmpty);
  }
}
