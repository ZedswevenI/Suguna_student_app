import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';

import '../../../core/services/app_snackbar.dart';
import '../../../core/services/auth_api_service.dart';
import '../../../core/services/tablet_owner.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController(
    text: kDebugMode ? '9062662590004' : '',
  );
  // 1154642680002
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  AuthApiService authApiService = AuthApiService();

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
      // Simulate login validation
      final username = usernameController.text.trim();
      // final password = passwordController.text.trim();

      if (username.isEmpty) {
        Get.snackbar(AppStrings.error, AppStrings.enterUsernamePassword);
        isLoading.value = false;
        return false;
      }
      final owner = await tabletOwner();
      if (owner != null && owner != username) {
        AppSnackbar.show(
          'This tablet belongs to another student.',
          type: SnackType.error,
        );
        return false;
      }
      final response = await authApiService.login(username: username);
      // Navigate to home page
      if (response['status'] == true) {
        context?.go(AppRoutes.home);
        AppSnackbar.show(response['message'] ?? 'Login successful');
        loginSuccess.value = true;
        return true;
      } else {
        AppSnackbar.show(
          response['message']?.toString() ?? 'Login failed',
          type: SnackType.error,
        );
        return false;
      }
    } catch (e) {
      AppSnackbar.show(e.toString(), type: SnackType.error);
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
