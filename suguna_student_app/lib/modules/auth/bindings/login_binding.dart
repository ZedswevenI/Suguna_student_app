import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/route_config.dart';
import 'package:suguna_student_app/modules/auth/controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    // Register GoRouter if not already registered
    if (!Get.isRegistered<GoRouter>()) {
      Get.put<GoRouter>(RouteConfig.router, permanent: true);
    }

    // Register LoginController
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
