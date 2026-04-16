import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../api/model/response/login/login_response.dart';

class SecureStorage {
  static const _keyAccessToken = 'access_token';
  // static const _keyFirebaseUID = 'firebase_uid';

  final _storage = const FlutterSecureStorage();

  //* Token Storage
  Future<void> saveToken(LoginResponse data) async {
    await Future.wait([
      _storage.write(key: _keyAccessToken, value: data.accessToken)
    ]);
  }

  // //* Save Firebase UID after Google Sign-In
  // Future<void> saveFirebaseUID(String uid) async {
  //   await _storage.write(key: _keyFirebaseUID, value: uid);
  // }

  // //* Read Firebase UID
  // Future<String?> getFirebaseUID() async {
  //   return _storage.read(key: _keyFirebaseUID);
  // }

  //* Read token
  Future<String?> getToken() async {
    return _storage.read(key: _keyAccessToken);
  }

  //* Clear ALL storage (both token + firebase uid)
  Future<void> clearToken() async {
    return _storage.deleteAll();
  }

  //* Check if user is already logged in (token OR firebase)
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    // final uid = await getFirebaseUID();
    return (token != null && token.isNotEmpty) ;
        // (uid != null && uid.isNotEmpty);
  }
}