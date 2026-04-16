import 'package:dio_practice/api/api_services/auth/auth_service.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../core/routes/routes_name.dart';
import '../../core/storage/secure_storage.dart';

class SplashController extends GetxController {
  final SecureStorage _storage = Get.find();
  final AuthService _authService = Get.find();

  @override
  void onReady() {
    super.onReady();
    _navigate();
  }


  Future<void> _navigate() async {

    // Check Firebase session (Google login & facebook login)
    final firebaseUser =  _authService.currentUser;

    // Check API token session
    final isLoggedIn = await _storage.isLoggedIn();

    Get.offAllNamed(
      (firebaseUser != null || isLoggedIn) ? RoutesName.home : RoutesName.login,
    );
  }
}