import 'package:get/get.dart';
import 'package:suguna_student_app/modules/calendar_activity/controllers/calendar_activity_controller.dart';

class CalendarActivityBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CalendarActivityController>(
      () => CalendarActivityController(),
    );
  }
}
