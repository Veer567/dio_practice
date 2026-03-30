
import 'package:dio_practice/screens/auth/LoginScreen.dart';
import 'package:dio_practice/screens/detail/DetailScreen.dart';
import 'package:dio_practice/screens/search/SearchScreen.dart';
import 'package:dio_practice/screens/splash/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:dio_practice/screens/home/HomeScreen.dart';
import 'routes_name.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case RoutesName.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case RoutesName.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      case RoutesName.search:
        return MaterialPageRoute(builder: (_) => SearchScreen());

      case RoutesName.detail:
        final movieId = settings.arguments as int;

        return MaterialPageRoute(
          builder: (_) => DetailScreen(movieId: movieId),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined')),
          ),
        );
    }
  }
}