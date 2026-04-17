// controllers/auth/auth_controller.dart
import 'package:get/get.dart';
import '../../api/api_services/auth/auth_service.dart';
import '../../api/model/request/login/login_request.dart';
import '../../core/storage/secure_storage.dart';
import '../../core/routes/routes_name.dart';

class AuthController extends GetxController {
  // Dependencies
  final AuthService _authService =AuthService();
  // final SecureStorage _secureStorage = SecureStorage();

  // Reactive state
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var isPasswordVisible = false.obs;

  // Text controller values (plain, no setState needed)
  // These are passed directly from TextFields via onChanged
  String _email = '';
  String _password = '';

  void onEmailChanged(String value) => _email = value;

  void onPasswordChanged(String value) => _password = value;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // Login
  Future<void> login() async {
    // Clear previous error
    errorMessage.value = '';

    // Basic validation
    if (_email.isEmpty || _password.isEmpty) {
      errorMessage.value = 'Please enter email and password';
      return;
    }

    try {
      isLoading.value = true;

      final request = LoginRequest(username: _email, password: _password);
      final response = await _authService.login(request);

      // Save token to secure storage
      if (response.data == null) {
        throw Exception("Invalid response from server");
      }
      await SecureStorage.saveToken(response.data!);

      // Navigate to home, clearing the login screen from the stack
      Get.offAllNamed(RoutesName.home);
    } catch (e) {
      errorMessage.value = _parseError(e);
    } finally {
      isLoading.value = false;
    }
  }

  // Error parsing helper
  String _parseError(dynamic e) {
    // Customize based on your ApiResponse error structure
    return e.toString().contains('401')
        ? 'Invalid username or password'
        : 'Something went wrong. Please try again.';
  }

  // Google Sign-In
  Future<void> loginWithGoogle() async {
    errorMessage.value = '';
    try {
      isLoading.value = true;
      final userCredential = await _authService.signInWithGoogle();
      if (userCredential == null) return;
      Get.offAllNamed(RoutesName.home);
    } catch (e) {
      errorMessage.value = 'Google Sign-In failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  //Facebook Sign-In
  Future<void> loginWithFacebook() async {
    errorMessage.value = '';
    try {
      isLoading.value = true;
      final userCredential = await _authService.signInWithFacebook();
      if (userCredential == null) return;
      Get.offAllNamed(RoutesName.home);
    } catch (e) {
      errorMessage.value = 'Facebook Sign-In failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
}

/*
  Future<void> logout() async {
    await _secureStorage.clearToken();
    Get.offAllNamed(RoutesName.login);
  }

Future<void> logoutGoogle() async {
    await _authService.signOutGoogle();
    await _secureStorage.clearToken();
    Get.offAllNamed(RoutesName.login);
  }*/
