import 'package:dio_practice/api/api_services/movie_service/movie_service_api.dart';
import 'package:dio_practice/screens/detail/detail_controller.dart';
import 'package:get/get.dart';

import '../../api/api_services/cast/cast_api.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MovieService>(() => MovieService());
    Get.lazyPut<DetailController>(() => DetailController(), fenix: false);
  }
}
