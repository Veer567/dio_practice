import 'package:dio_practice/core/constants.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/images_assets.dart';
import 'package:dio_practice/res/spaces.dart';
import 'package:dio_practice/res/string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'auth_controller.dart';

class LoginScreen extends GetView<AuthController> {
  LoginScreen({super.key});

  static OutlineInputBorder textFieldBorder = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.grey),
    borderRadius: BorderRadius.all(Radius.circular(Constants.cornerRadius20)),
  );

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(''),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Constants.padding20),
          child: Form(
            key: _formKey,

            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: .start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(AppString.hi, style: AppFont.font24),

                  spaceH15,

                  Text(
                    textAlign: .center,
                    AppString.welcomeBack,
                    style: AppFont.font14.copyWith(),
                  ),

                  spaceH50,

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

                  SpaceH30(),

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

                  SpaceH20(),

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

                  SpaceH20(),
                  // ── Error message ─
                  Obx(
                    () => controller.errorMessage.value.isNotEmpty
                        ? Padding(
                            padding:  EdgeInsets.only(bottom: Constants.padding12),
                            child: Text(
                              controller.errorMessage.value,
                              style:  TextStyle(
                                color: Colors.red,
                                fontSize: constants.fontSize14px,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),

                  // ── Login button
                  SpaceH30(),

                  Obx(
                    () => SizedBox(
                      width: .maxFinite,
                      height: Constants.loginButtonHeight,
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
                                  minWidth: Constants.size28px,
                                  minHeight: Constants.size28px,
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

                  SpaceH20(),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Constants.padding16,
                    ),
                    child: Row(
                      children: [
                        const Expanded(child: Divider(color: AppColors.dark)),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: Constants.padding10,
                          ),
                          child: Text(AppString.or, style: AppFont.font14),
                        ),
                        const Expanded(child: Divider(color: AppColors.dark)),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: .center,
                    spacing: Constants.padding20,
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
