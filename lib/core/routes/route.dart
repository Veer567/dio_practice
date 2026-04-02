import 'package:dio_practice/core/routes/routes_name.dart';
import 'package:dio_practice/screens/auth/auth_binding.dart';
import 'package:dio_practice/screens/auth/auth_view.dart';
import 'package:dio_practice/screens/detail/detail_binding.dart';
import 'package:dio_practice/screens/detail/detail_view.dart';
import 'package:dio_practice/screens/home/home_binding.dart';
import 'package:dio_practice/screens/home/home_screen.dart';
import 'package:dio_practice/screens/search/search_binding.dart';
import 'package:dio_practice/screens/search/search_view.dart';
import 'package:dio_practice/screens/splash/splash_binding.dart';
import 'package:dio_practice/screens/splash/splash_view.dart';
import 'package:get/get_navigation/get_navigation.dart';

class AppRoutes {
  static final List<GetPage> pages = [
    GetPage(name: RoutesName.splash, page: () => const SplashScreen() , binding: SplashBinding()),
    GetPage(name: RoutesName.login, page: () =>  LoginScreen() , binding: AuthBinding()),
    GetPage(name: RoutesName.home, page: () => const HomeScreen() , binding: HomeBinding()),
    GetPage(name: RoutesName.detail, page: () => const DetailScreen() , binding: DetailBinding() ),
    GetPage(name: RoutesName.search, page: () => const SearchScreen() , binding: SearchBinding() ),
  ];
}
