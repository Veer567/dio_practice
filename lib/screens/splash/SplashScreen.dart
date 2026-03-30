import 'package:dio_practice/core/routes/routes_name.dart';
import 'package:dio_practice/core/storage/secure_storage.dart';
import 'package:dio_practice/res/font.dart';
import 'package:dio_practice/res/string.dart';
import 'package:flutter/material.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:dio_practice/res/images_assets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final _storage = SecureStorage();

  Future<void> _navigate() async {
    // Minimum splash duration so it doesn't flash
    final results = await Future.wait([
      _storage.isLoggedIn(),
      Future.delayed(const Duration(seconds: 2)),
    ]);

    if (!mounted) return;

    // results[0] is the bool from isLoggedIn()
    final isLoggedIn = results[0] as bool? ?? false;
    Navigator.pushReplacementNamed(
      context,
      isLoggedIn ? RoutesName.home : RoutesName.login,
    );
  }

  @override
  void initState() {
    super.initState();
    _navigate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(ImagesAssets.appLogo),
             SizedBox(height: 16),
            Text(AppString.appName ,style: AppFont.splash1)
          ],
        ),
      ),
    );
  }
}
