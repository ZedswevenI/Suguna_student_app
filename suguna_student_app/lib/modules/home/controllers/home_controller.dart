import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';

class HomeController extends GetxController {
  // Observable variables
  var isLoading = false.obs;
  late GoRouter router;

  @override
  void onInit() {
    super.onInit();
    // Initialize home data
  }

  void setRouter(GoRouter routerInstance) {
    router = routerInstance;
  }

  // Navigation methods
  void navigateToMyProfile() {
    router.go(AppRoutes.myProfile);
  }

  void navigateToMyTimetable() {
    router.go(AppRoutes.myTimetable);
  }

  void navigateToMyCirculars() {
    router.go(AppRoutes.myCirculars);
  }

  void navigateToMyAttendance() {
    router.go(AppRoutes.myAttendance);
  }

  void navigateToMyPerformanceReport() {
    router.go(AppRoutes.myPerformanceReport);
  }

  void navigateToMyFiis() {
    router.go(AppRoutes.myFiis);
  }

  void navigateToSupport() {
    router.go(AppRoutes.support);
  }

  void navigateToPackageCompletionReport() {
    router.go(AppRoutes.packageCompletionReport);
  }

  void navigateToMyFeedback() {
    router.go(AppRoutes.myFeedback);
  }
}
