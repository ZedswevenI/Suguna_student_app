import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_circulars/controllers/my_circulars_controller.dart';

class MyCircularsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyCircularsController>(() => MyCircularsController());
  }
}

