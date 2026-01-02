import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/modules/home/controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(
        title: AppStrings.appName,
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.showLogoutDialog(context),
            tooltip: AppStrings.logout,
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildModuleCard(
            context,
            title: AppStrings.myProfile,
            icon: Icons.person,
            onTap: controller.navigateToMyProfile,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myTimetable,
            icon: Icons.calendar_today,
            onTap: controller.navigateToMyTimetable,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myCirculars,
            icon: Icons.notifications,
            onTap: controller.navigateToMyCirculars,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myAttendance,
            icon: Icons.check_circle,
            onTap: controller.navigateToMyAttendance,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.performanceReport,
            icon: Icons.assessment,
            onTap: controller.navigateToMyPerformanceReport,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myFiis,
            icon: Icons.school,
            onTap: controller.navigateToMyFiis,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.support,
            icon: Icons.support_agent,
            onTap: controller.navigateToSupport,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.packageCompletion,
            icon: Icons.task_alt,
            onTap: controller.navigateToPackageCompletionReport,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myFeedback,
            icon: Icons.feedback,
            onTap: controller.navigateToMyFeedback,
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
