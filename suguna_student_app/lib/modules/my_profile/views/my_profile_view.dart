import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_profile/controllers/my_profile_controller.dart';

class MyProfileView extends GetView<MyProfileController> {
  const MyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myProfile),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              // Title Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  children: [
                    // Title
                    AppText.headlineMedium(
                      AppStrings.myProfileTitle,
                      color: AppColors.accent,
                    ),
                    const SizedBox(height: 16),
                    // Student Icon
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey[200],
                        border: Border.all(
                          color: AppColors.accentLight,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.school,
                        size: 50,
                        color: Colors.lightBlue[600],
                      ),
                    ),
                  ],
                ),
              ),
              // Profile Details Section
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileRow(
                      context,
                      label: AppStrings.name,
                      value: controller.profileData['name'] ?? AppStrings.na,
                    ),
                    const SizedBox(height: 20),
                    _buildProfileRow(
                      context,
                      label: AppStrings.enrolmentNo,
                      value:
                          controller.profileData['enrolmentNo'] ??
                          AppStrings.na,
                    ),
                    const SizedBox(height: 20),
                    _buildProfileRow(
                      context,
                      label: AppStrings.programName,
                      value:
                          controller.profileData['programName'] ??
                          AppStrings.na,
                      isMultiline: true,
                    ),
                    const SizedBox(height: 20),
                    _buildProfileRow(
                      context,
                      label: AppStrings.batchCode,
                      value:
                          controller.profileData['batchCode'] ?? AppStrings.na,
                    ),
                    const SizedBox(height: 20),
                    _buildProfileRow(
                      context,
                      label: AppStrings.studyCentre,
                      value:
                          controller.profileData['studyCentre'] ??
                          AppStrings.na,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildProfileRow(
    BuildContext context, {
    required String label,
    required String value,
    bool isMultiline = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          label,
          style: AppTextStyle.labelLarge,
          color: AppColors.textSecondary,
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.backgroundLight,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: AppText(
            value,
            style: AppTextStyle.bodyLarge,
            color: AppColors.textPrimary,
            fontSize: 16,
            maxLines: isMultiline ? null : 1,
            overflow: isMultiline
                ? TextOverflow.visible
                : TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
