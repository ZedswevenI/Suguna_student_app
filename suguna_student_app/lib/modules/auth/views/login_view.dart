import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_keyboard.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/auth/controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (ResponsiveHelper.isTablet(context)) {
              return _buildTabletLayout(context);
            } else {
              return _buildMobileLayout(context);
            }
          },
        ),
      ),
    );
  }

  // Mobile Layout
  Widget _buildMobileLayout(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: controller.formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo/Icon
              Container(
                width: 100,
                height: 100,
                margin: const EdgeInsets.only(bottom: 32),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withValues(alpha: 0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(Icons.school, size: 50, color: Colors.white),
              ),
              // App Title
              AppText(
                AppStrings.appName,
                style: AppTextStyle.headlineMedium,
                textAlign: TextAlign.center,
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
              const SizedBox(height: 8),
              AppText.bodyLarge(
                AppStrings.welcomeBack,
                textAlign: TextAlign.center,
                color: Colors.grey,
              ),
              const SizedBox(height: 48),
              // Username — entered on the in-app keypad below; no
              // TextField, so the OS keyboard never opens.
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text(
                  AppStrings.username,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              KeyboardInputBox(
                controller: controller.usernameController,
                hint: AppStrings.enterUsername,
                icon: Icons.person,
                fontSize: 18,
              ),
              const SizedBox(height: 16),
              AppKeyboard(
                layout: AppKeyboardLayout.digits,
                keyWidth: 64,
                keyHeight: 48,
                onKey: (k) =>
                    applyKeyboardKey(controller.usernameController, k),
              ),
              // const SizedBox(height: 20),
              // // Password Field
              // Obx(
              //   () => TextFormField(
              //     controller: controller.passwordController,
              //     obscureText: controller.obscurePassword.value,
              //     decoration: InputDecoration(
              //       labelText: AppStrings.password,
              //       hintText: AppStrings.enterPassword,
              //       prefixIcon: const Icon(Icons.lock),
              //       suffixIcon: IconButton(
              //         icon: Icon(
              //           controller.obscurePassword.value
              //               ? Icons.visibility_off
              //               : Icons.visibility,
              //         ),
              //         onPressed: controller.togglePasswordVisibility,
              //       ),
              //       border: OutlineInputBorder(
              //         borderRadius: BorderRadius.circular(12),
              //       ),
              //       filled: true,
              //       fillColor: Colors.grey[50],
              //     ),
              //     validator: (value) {
              //       if (value == null || value.trim().isEmpty) {
              //         return AppStrings.enterPasswordError;
              //       }
              //       if (value.length < 6) {
              //         return AppStrings.passwordMinLength;
              //       }
              //       return null;
              //     },
              //     textInputAction: TextInputAction.done,
              //     onFieldSubmitted: (_) => controller.login(context),
              //   ),
              // ),
              const SizedBox(height: 32),
              // Login Button (disabled until a username is entered)
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller.usernameController,
                builder: (context, _, __) => Obx(
                () => SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value ||
                            controller.usernameController.text.trim().isEmpty
                        ? null
                        : () => controller.login(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : AppText(
                            AppStrings.login,
                            style: AppTextStyle.titleMedium,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                  ),
                ),
                ),
              ),
              const SizedBox(height: 16),
              // Forgot Password Link
              // TextButton(
              //   onPressed: () {
              //     Get.snackbar(
              //       AppStrings.info,
              //       AppStrings.contactAdminPasswordReset,
              //     );
              //   },
              //   child: AppText.bodyMedium(
              //     AppStrings.forgotPassword,
              //     color: AppColors.primary,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  // Tablet/iPad Layout - Centered with larger form
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(48),
          child: Form(
            key: controller.formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Logo/Icon
                Container(
                  width: 140,
                  height: 140,
                  margin: const EdgeInsets.only(bottom: 40),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.purple.withValues(alpha: 0.3),
                        blurRadius: 15,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.school,
                    size: 70,
                    color: Colors.white,
                  ),
                ),
                // App Title
                AppText(
                  AppStrings.appName,
                  style: AppTextStyle.headlineMedium,
                  textAlign: TextAlign.center,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 36,
                ),
                const SizedBox(height: 12),
                AppText(
                  AppStrings.welcomeBack,
                  style: AppTextStyle.bodyLarge,
                  textAlign: TextAlign.center,
                  color: Colors.grey,
                  fontSize: 18,
                ),
                const SizedBox(height: 56),
                // Username — entered on the in-app keypad below; no
                // TextField, so the OS keyboard never opens.
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 8),
                  child: Text(
                    AppStrings.username,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                KeyboardInputBox(
                  controller: controller.usernameController,
                  hint: AppStrings.enterUsername,
                  icon: Icons.person,
                  fontSize: 20,
                ),
                const SizedBox(height: 16),
                AppKeyboard(
                  layout: AppKeyboardLayout.digits,
                  keyWidth: 72,
                  keyHeight: 52,
                  onKey: (k) =>
                      applyKeyboardKey(controller.usernameController, k),
                ),
                // const SizedBox(height: 24),
                // // Password Field
                // Obx(
                //   () => TextFormField(
                //     controller: controller.passwordController,
                //     obscureText: controller.obscurePassword.value,
                //     style: const TextStyle(fontSize: 18),
                //     decoration: InputDecoration(
                //       labelText: AppStrings.password,
                //       hintText: AppStrings.enterPassword,
                //       prefixIcon: const Icon(Icons.lock, size: 28),
                //       suffixIcon: IconButton(
                //         icon: Icon(
                //           controller.obscurePassword.value
                //               ? Icons.visibility_off
                //               : Icons.visibility,
                //           size: 28,
                //         ),
                //         onPressed: controller.togglePasswordVisibility,
                //       ),
                //       border: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(16),
                //       ),
                //       filled: true,
                //       fillColor: Colors.grey[50],
                //       contentPadding: const EdgeInsets.symmetric(
                //         horizontal: 20,
                //         vertical: 20,
                //       ),
                //     ),
                //     validator: (value) {
                //       if (value == null || value.trim().isEmpty) {
                //         return AppStrings.enterPasswordError;
                //       }
                //       if (value.length < 6) {
                //         return AppStrings.passwordMinLength;
                //       }
                //       return null;
                //     },
                //     textInputAction: TextInputAction.done,
                //     onFieldSubmitted: (_) => controller.login(context),
                //   ),
                // ),
                const SizedBox(height: 40),
                // Login Button (disabled until a username is entered)
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller.usernameController,
                  builder: (context, _, __) => Obx(
                  () => SizedBox(
                    height: 60,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value ||
                              controller.usernameController.text.trim().isEmpty
                          ? null
                          : () => controller.login(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 3,
                      ),
                      child: controller.isLoading.value
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : AppText(
                              AppStrings.login,
                              style: AppTextStyle.titleMedium,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.white,
                            ),
                    ),
                  ),
                  ),
                ),
                const SizedBox(height: 20),
                // Forgot Password Link
                /*TextButton(
                  onPressed: () {
                    Get.snackbar(
                      AppStrings.info,
                      AppStrings.contactAdminPasswordReset,
                    );
                  },
                  child: AppText(
                    AppStrings.forgotPassword,
                    style: AppTextStyle.bodyMedium,
                    color: AppColors.primary,
                    fontSize: 16,
                  ),
                ),*/
              ],
            ),
          ),
        ),
      ),
    );
  }
}
