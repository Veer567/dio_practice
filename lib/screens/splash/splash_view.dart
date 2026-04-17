import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/spaces.dart';
import 'package:dio_practice/res/string.dart';
import 'package:dio_practice/screens/splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:dio_practice/res/images_assets.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller;
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(ImagesAssets.appLogo),
             SpaceH30(),
            Text(AppString.appName ,style: AppFont.splash1)
          ],
        ),
      ),
    );
  }
}
