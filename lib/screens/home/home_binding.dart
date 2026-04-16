import 'package:dio_practice/api/api_services/auth/auth_service.dart';
import 'package:dio_practice/api/api_services/movie_service/movie_service_api.dart';
import 'package:dio_practice/screens/home/home_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MovieService>(() => MovieService( ) , fenix: true);
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<AuthService>(() => AuthService());


  }
}
