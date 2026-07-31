import 'package:dio_practice/api/api_services/search/search_api.dart';
import 'package:get/get.dart';
import 'search_controller.dart';

class SearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchService>(() => SearchService());
    Get.lazyPut<SearchyController>(() => SearchyController());
  }
}