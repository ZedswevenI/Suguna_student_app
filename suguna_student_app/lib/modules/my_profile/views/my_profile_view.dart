import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/modules/my_profile/controllers/my_profile_controller.dart';

class MyProfileView extends GetView<MyProfileController> {
  const MyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textWhite,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.home),
        ),
      ),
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
                    Text(
                      'myPROFILE',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.lightBlue[600],
                      ),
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
                      label: 'Name',
                      value: controller.profileData['name'] ?? 'N/A',
                    ),
                    const SizedBox(height: 20),
                    _buildProfileRow(
                      context,
                      label: 'Enrolment No.',
                      value: controller.profileData['enrolmentNo'] ?? 'N/A',
                    ),
                    const SizedBox(height: 20),
                    _buildProfileRow(
                      context,
                      label: 'Program Name',
                      value: controller.profileData['programName'] ?? 'N/A',
                      isMultiline: true,
                    ),
                    const SizedBox(height: 20),
                    _buildProfileRow(
                      context,
                      label: 'Batch Code',
                      value: controller.profileData['batchCode'] ?? 'N/A',
                    ),
                    const SizedBox(height: 20),
                    _buildProfileRow(
                      context,
                      label: 'Study Centre',
                      value: controller.profileData['studyCentre'] ?? 'N/A',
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
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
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
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textPrimary,
              height: isMultiline ? 1.4 : 1.2,
            ),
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
