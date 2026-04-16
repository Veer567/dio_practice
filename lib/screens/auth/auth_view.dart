import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/images_assets.dart';
import 'package:dio_practice/res/string.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'auth_controller.dart';

class LoginScreen extends GetView<AuthController> {
  LoginScreen({super.key});

  static const OutlineInputBorder textFieldBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.grey),
    borderRadius: BorderRadius.all(Radius.circular(20)),
  );

  final _formKey = GlobalKey<FormState>();

  @override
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

                  SizedBox(height: 6.h),





























































































































































                  // Username field
                  TextFormField(
                    autofocus: true,
                    onChanged: controller.onEmailChanged,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: AppString.username1,
                      prefixIcon: const Icon(Icons.person_outline),
                      border: textFieldBorder,
                      focusedBorder: textFieldBorder.copyWith(
                        borderSide: BorderSide(color: AppColors.primary),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppString.usernameReq;
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 3.h),

                  // Password field
                  Obx(
                    () => TextFormField(
                      onChanged: controller.onPasswordChanged,
                      obscureText: !controller.isPasswordVisible.value,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        labelText: AppString.pass,
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: textFieldBorder,
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.isPasswordVisible.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () =>
                              controller.togglePasswordVisibility(),
                        ),
                        focusedBorder: textFieldBorder.copyWith(
                          borderSide: BorderSide(color: AppColors.primary),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return AppString.passReq;
                        }
                        if (value.trim().length < 6) {
                          return AppString.passShort;
                        }
                        return null;
                      },
                    ),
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

                  SizedBox(height: 2.h),
                  // ── Error message ─
                  Obx(
                    () => controller.errorMessage.value.isNotEmpty
                        ? Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Text(
                              controller.errorMessage.value,
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 13,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),

                  // ── Login button
                  SizedBox(height: 4.h),

                  Obx(
                    () => SizedBox(
                      width: .maxFinite,
                      height: 6.h,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                        onPressed: controller.isLoading.value
                            ? null
                            : () => _login(controller),

                        child: controller.isLoading.value
                            ? CircularProgressIndicator(
                                constraints: BoxConstraints(
                                  minWidth: 22,
                                  minHeight: 22,
                                ),

                                color: AppColors.white,
                              )
                            : Text(
                                AppString.login,
                                style: AppFont.font16.copyWith(
                                  fontWeight: .w500,
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(height: 2.h),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 3.h),
                    child: Row(
                      children: [
                        const Expanded(child: Divider(color: AppColors.dark)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 3.w),
                          child: Text(AppString.or, style: AppFont.font14,),
                        ),
                        const Expanded(child: Divider(color : AppColors.dark)),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: .center,
                    spacing: 5.w,
                    children: [
                      // Inside your login screen widget
                      InkWell(
                        onTap: () => controller.loginWithGoogle(),
                        child: SvgPicture.asset(ImagesAssets.googleIcon),
                      ),

                      InkWell(
                        onTap: () => controller.loginWithFacebook(),
                        child: SvgPicture.asset(ImagesAssets.facebookIcon),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _login(AuthController c) {
    if (_formKey.currentState!.validate()) {
      c.login();
    }
  }
}
