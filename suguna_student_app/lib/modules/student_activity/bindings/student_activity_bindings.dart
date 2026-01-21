import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_timetable/controllers/my_timetable_controller.dart';
import 'package:suguna_student_app/modules/student_activity/controllers/student_activity_controller.dart';

class StudentActivityBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentActivityController>(() => StudentActivityController());
  }
}

