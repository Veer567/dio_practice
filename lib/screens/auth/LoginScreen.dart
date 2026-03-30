import 'package:dio_practice/api/api_services/auth/auth_service.dart';
import 'package:dio_practice/api/model/request/login/login_request.dart';
import 'package:dio_practice/core/routes/routes_name.dart';
import 'package:dio_practice/core/storage/secure_storage.dart';
import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/string.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const OutlineInputBorder textFieldBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.grey),
    borderRadius: BorderRadius.all(Radius.circular(20)),
  );
  final _authService = AuthService();
  final _storage = SecureStorage();

  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = false;
  String? _errorMessage;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  //Login Logic

  Future<void> _onLogin() async {
    // 1. Dismiss keyboard
    FocusScope.of(context).unfocus();

    // 2. Validate form
    if (!_formKey.currentState!.validate()) return;

    // 3. Prevent duplicate taps
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await _authService.login(
        LoginRequest(
          username: _usernameController.text.trim(),
          password: _passwordController.text.trim(),
        ),
      );

      if (!mounted) return;

      // 4. Handle success
      if (response.isSuccess && response.data != null) {
        await _storage.saveToken(response.data!);

        if (!mounted) return;

        Navigator.pushReplacementNamed(context, RoutesName.home);
      }
      // 5. Handle API-level failure
      else {
        setState(() {
          _errorMessage = response.message ?? "Login failed. Try again.";
        });
      }
    }

    // 6. Handle exceptions (REAL WORLD)
    catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString();
      });
    }

    // 7. Always stop loader
    finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(AppString.login, style: AppFont.font16),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,

            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: .start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(AppString.hi, style: AppFont.font24),
                  SizedBox(height: 1.h),
                  Text(
                    textAlign: .center,
                    AppString.welcomeBack,
                    style: AppFont.font14.copyWith(),
                  ),

                  SizedBox(height: 11.h),

                  // ── Username field ──────────────────────
                  TextFormField(
                    autofocus: true,
                    controller: _usernameController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Username',
                      prefixIcon: const Icon(Icons.person_outline),
                      border: textFieldBorder,
                      focusedBorder: textFieldBorder.copyWith(
                        borderSide: BorderSide(color: AppColors.primary),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Username is required';
                      }
                      return null;

                    },

                  ),
                  SizedBox(height: 3.h),

                  // ── Password field ──────────────────────
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) {
                      _onLogin();
                    },
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: textFieldBorder,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      focusedBorder: textFieldBorder.copyWith(
                        borderSide: BorderSide(color: AppColors.primary),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Password is required';
                      }
                      if (value.trim().length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 2.h),
                  Align(
                    alignment: .centerEnd,
                    child: Text(
                      AppString.forgot,
                      style: AppFont.font14.copyWith(
                        color: AppColors.primary,
                        fontWeight: .w500,
                      ),
                      textAlign: .end,
                    ),
                  ),

                  SizedBox(height: 1.h),
                  // ── Error message ─
                  if (_errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 13),
                    ),
                  ),

                  // ── Login button
                  SizedBox(height: 5.h),
                  SizedBox(
                    width: .maxFinite,
                    height: 6.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                      ),
                      onPressed: _isLoading ? null : _onLogin,

                      child: _isLoading
                          ? CircularProgressIndicator(
                        constraints: BoxConstraints(
                          minWidth: 22,
                          minHeight: 22
                        ),

                            color: AppColors.white,
                          )
                          : Text(
                              AppString.login,
                              style: AppFont.font16.copyWith(fontWeight: .w500),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
