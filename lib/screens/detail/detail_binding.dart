import 'package:dio_practice/screens/detail/detail_controller.dart';
import 'package:get/get.dart';

import '../../api/api_services/cast/cast_api.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut<DetailController>(() => DetailController(), fenix: false);
  }
}
