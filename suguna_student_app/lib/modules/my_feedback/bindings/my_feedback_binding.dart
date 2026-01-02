import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_feedback/controllers/my_feedback_controller.dart';

class MyFeedbackBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyFeedbackController>(() => MyFeedbackController());
  }
}

