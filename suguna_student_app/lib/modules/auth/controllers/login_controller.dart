import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  var isLoading = false.obs;
  var obscurePassword = true.obs;
  var loginSuccess = false.obs;

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  Future<bool> login(BuildContext? context) async {
    if (!formKey.currentState!.validate()) {
      return false;
    }

    isLoading.value = true;
    try {
      // TODO: Implement API call to authenticate user
      await Future.delayed(const Duration(seconds: 1));

      // Simulate login validation
      final username = usernameController.text.trim();
      final password = passwordController.text.trim();

      if (username.isEmpty || password.isEmpty) {
        Get.snackbar(AppStrings.error, AppStrings.enterUsernamePassword);
        isLoading.value = false;
        return false;
      }

      // For demo purposes, accept any non-empty credentials
      // In production, replace this with actual API call

      // Navigate to home page
      if (context != null) {
        context.go(AppRoutes.home);
        Get.snackbar(AppStrings.success, AppStrings.loginSuccessful);
        loginSuccess.value = true;
        return true;
      } else {
        // Fallback: try to get router from Get
        try {
          final router = Get.find<GoRouter>();
          router.go(AppRoutes.home);
          Get.snackbar(AppStrings.success, AppStrings.loginSuccessful);
          loginSuccess.value = true;
          return true;
        } catch (e) {
          Get.snackbar(AppStrings.error, 'Navigation failed');
          return false;
        }
      }
    } catch (e) {
      Get.snackbar(
        AppStrings.error,
        '${AppStrings.loginFailed}: ${e.toString()}',
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
