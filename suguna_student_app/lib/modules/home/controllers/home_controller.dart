import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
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
    router.push(AppRoutes.myProfile);
  }

  // Navigation methods
  void navigateToAssessments() {
    router.push(AppRoutes.myAssessments);
  }

  // Navigation methods
  void navigateToQuestions() {
    router.push(AppRoutes.bookmarkedQuestionsView);
  }

  void navigateToActivities() {
    router.push(AppRoutes.studentActivityView);
  }

  void navigateToMyTimetable() {
    router.push(AppRoutes.myTimetable);
  }

  void navigateToMyCirculars() {
    router.push(AppRoutes.myCirculars);
  }

  void navigateToMyAttendance() {
    router.push(AppRoutes.myAttendance);
  }

  void navigateToMyPerformanceReport() {
    router.push(AppRoutes.myPerformanceReport);
  }

  void navigateToMyFiis() {
    router.push(AppRoutes.myFiis);
  }

  void navigateToSupport() {
    router.push(AppRoutes.support);
  }

  void navigateToPackageCompletionReport() {
    router.push(AppRoutes.packageCompletionReport);
  }

  void navigateToMyFeedback() {
    router.push(AppRoutes.myFeedback);
  }

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(AppStrings.logout),
          content: Text(AppStrings.logoutConfirmation),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: Text(AppStrings.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                logout();
              },
              style: TextButton.styleFrom(foregroundColor: AppColors.error),
              child: Text(AppStrings.logout),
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
      AppStrings.success,
      AppStrings.logoutSuccessful,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
