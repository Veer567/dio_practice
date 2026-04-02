import 'package:dio_practice/api/api_client.dart';
import 'package:get/get.dart';

class IntialBindind  extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put<ApiClient>(ApiClient(), permanent: true );
  }


}