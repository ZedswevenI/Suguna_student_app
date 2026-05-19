import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:managed_configurations/managed_configurations.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';
import 'package:suguna_student_app/core/services/profile_api_service.dart';

class HomeController extends GetxController {
  // Observable variables
  var isLoading = false.obs;
  var feedbackEnabled = false.obs;
  var isMdmManaged = false.obs;
  late GoRouter router;
  AuthApiService authApiService = AuthApiService();
  final profileApiService = ServiceLocator.get<ProfileApiService>();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
    _checkMdmConfig();
  }

  Future<void> _checkMdmConfig() async {
    try {
      final config = await ManagedConfigurations().getManagedConfigurations;
      final studentId = config?['student_id']?.toString();
      isMdmManaged.value = studentId != null && studentId.isNotEmpty;
    } catch (_) {
      isMdmManaged.value = false;
    }
  }

  Future<void> fetchProfile() async {
    try {
      final response = await profileApiService.getProfile();
      print("Feedback ${response['data']['feedbackEnabled'] }");
      if (response['status'] == true && response['data'] != null) {
        feedbackEnabled.value = response['data']['feedbackEnabled'] ?? false;
      }
    } catch (e) {
      debugPrint("Error fetching profile: $e");
    }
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

  void navigateToCalendarActivity() {
    router.push(AppRoutes.calendarActivity);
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
    router.push(AppRoutes.subjectsView);
    // router.push(AppRoutes.myFiis);
  }

  void navigateToSupport() {
    router.push(AppRoutes.support);
  }

  void navigateToPackageCompletionReport() {
    router.push(AppRoutes.subjectsViewPackage);
  }


  void navigateToChats() {
    router.push(AppRoutes.chats);
  }

  void navigateToPtm() {
    router.push(AppRoutes.toPtm);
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

  void logout() async {
    // TODO: Clear user session, tokens, etc.
    // Clear any stored data
    Get.clearRouteTree();

    // Navigate to login page
    authApiService.logout();
    await Future.delayed(Duration(milliseconds: 500));
    router.go(AppRoutes.login);
    AppSnackbar.show(AppStrings.logoutSuccessful,);
  }
}
