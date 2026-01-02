import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_profile/controllers/my_profile_controller.dart';

class MyProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyProfileController>(() => MyProfileController());
  }
}

