import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_performance_report/controllers/my_performance_report_controller.dart';

class MyPerformanceReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyPerformanceReportController>(
        () => MyPerformanceReportController());
  }
}

