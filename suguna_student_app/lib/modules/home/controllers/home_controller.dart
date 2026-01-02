import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';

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

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                logout();
              },
              style: TextButton.styleFrom(foregroundColor: AppColors.error),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  void logout() {
    // TODO: Clear user session, tokens, etc.
    // Clear any stored data
    Get.clearRouteTree();

    // Navigate to login page
    router.go(AppRoutes.login);

    Get.snackbar(
      'Success',
      'Logged out successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
