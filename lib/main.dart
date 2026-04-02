import 'package:dio_practice/core/routes/route.dart';
import 'package:dio_practice/core/routes/routes_name.dart';
import 'package:dio_practice/intial_bindind.dart';
import 'package:dio_practice/res/string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:responsive_sizer/responsive_sizer.dart';



Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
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
      theme: ThemeData.dark(
        useMaterial3: true
      ),

      initialRoute: RoutesName.splash,
      getPages: AppRoutes.pages,

      initialBinding: IntialBindind(),

    );
  }
}

