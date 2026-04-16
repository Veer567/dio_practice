import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio_practice/core/routes/route.dart';
import 'package:dio_practice/core/routes/routes_name.dart';
import 'package:dio_practice/intial_bindind.dart';
import 'package:dio_practice/res/string.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CachedNetworkImage.evictFromCache(
      "https://image.tmdb.org/t/p/w500/7wIBfBl2gejt6xHxNSK0reVIm7E.jpg");
  // or clear all cache
  await DefaultCacheManager().emptyCache();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return MyApp();
      },
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppString.appName,
      theme: ThemeData.dark(useMaterial3: true),

      initialRoute: RoutesName.splash,
      getPages: AppRoutes.pages,

      initialBinding: InitialBinding(),
    );
  }
}
