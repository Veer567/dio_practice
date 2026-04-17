import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../api/api_services/auth/auth_service.dart';
import '../../core/storage/secure_storage.dart';
import 'splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // Get.put(SecureStorage());
    // Get.lazyPut<AuthService>(() => AuthService());

    Get.put(SplashController());  }
}