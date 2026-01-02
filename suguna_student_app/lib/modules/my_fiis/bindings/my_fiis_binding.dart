import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_fiis/controllers/my_fiis_controller.dart';

class MyFiisBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyFiisController>(() => MyFiisController());
  }
}

