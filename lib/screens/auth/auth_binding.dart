import 'package:dio_practice/api/api_services/auth/auth_service.dart';
import 'package:get/get.dart';
import '../../core/storage/secure_storage.dart';
import 'auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SecureStorage());
    Get.lazyPut<AuthService>(() => AuthService());  // No argument needed
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
