import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../core/routes/routes_name.dart';
import '../../core/storage/secure_storage.dart';

class SplashController extends GetxController {
  final SecureStorage _storage = Get.find();

  @override
  void onReady() {
    super.onReady();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));

    final isLoggedIn = await _storage.isLoggedIn();

    Get.offAllNamed(
      isLoggedIn ? RoutesName.home : RoutesName.login,
    );
  }
}