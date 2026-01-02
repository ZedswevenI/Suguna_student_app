import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/modules/home/controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(
        title: 'Suguna Student App',
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.showLogoutDialog(context),
            tooltip: 'Logout',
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
            title: 'My Profile',
            icon: Icons.person,
            onTap: controller.navigateToMyProfile,
          ),
          _buildModuleCard(
            context,
            title: 'My Timetable',
            icon: Icons.calendar_today,
            onTap: controller.navigateToMyTimetable,
          ),
          _buildModuleCard(
            context,
            title: 'My Circulars',
            icon: Icons.notifications,
            onTap: controller.navigateToMyCirculars,
          ),
          _buildModuleCard(
            context,
            title: 'My Attendance',
            icon: Icons.check_circle,
            onTap: controller.navigateToMyAttendance,
          ),
          _buildModuleCard(
            context,
            title: 'Performance Report',
            icon: Icons.assessment,
            onTap: controller.navigateToMyPerformanceReport,
          ),
          _buildModuleCard(
            context,
            title: 'My FIIS',
            icon: Icons.school,
            onTap: controller.navigateToMyFiis,
          ),
          _buildModuleCard(
            context,
            title: 'Support',
            icon: Icons.support_agent,
            onTap: controller.navigateToSupport,
          ),
          _buildModuleCard(
            context,
            title: 'Package Completion',
            icon: Icons.task_alt,
            onTap: controller.navigateToPackageCompletionReport,
          ),
          _buildModuleCard(
            context,
            title: 'My Feedback',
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
