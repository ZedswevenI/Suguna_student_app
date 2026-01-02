import 'package:get/get.dart';
import 'package:suguna_student_app/modules/package_completion_report/controllers/package_completion_report_controller.dart';

class PackageCompletionReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PackageCompletionReportController>(
        () => PackageCompletionReportController());
  }
}

