import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_timetable/controllers/my_timetable_controller.dart';

class MyTimetableBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyTimetableController>(() => MyTimetableController());
  }
}

