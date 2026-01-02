import 'package:get/get.dart';
import 'package:suguna_student_app/core/routes/route_config.dart';
import 'package:suguna_student_app/modules/home/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Register HomeController
    final controller = Get.put<HomeController>(HomeController());
    // Set router instance
    controller.setRouter(RouteConfig.router);
  }
}
