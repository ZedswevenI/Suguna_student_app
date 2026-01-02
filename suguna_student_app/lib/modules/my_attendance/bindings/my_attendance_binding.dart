import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_attendance/controllers/my_attendance_controller.dart';

class MyAttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyAttendanceController>(() => MyAttendanceController());
  }
}

