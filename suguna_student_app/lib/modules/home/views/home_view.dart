import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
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
            color: _getProfileColor(),
            onTap: controller.navigateToMyProfile,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myTimetable,
            icon: Icons.calendar_today,
            color: _getTimetableColor(),
            onTap: controller.navigateToMyTimetable,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myCirculars,
            icon: Icons.notifications,
            color: _getCircularsColor(),
            onTap: controller.navigateToMyCirculars,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myAttendance,
            icon: Icons.check_circle,
            color: _getAttendanceColor(),
            onTap: controller.navigateToMyAttendance,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.performanceReport,
            icon: Icons.assessment,
            color: _getPerformanceColor(),
            onTap: controller.navigateToMyPerformanceReport,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myFiis,
            icon: Icons.school,
            color: _getFiisColor(),
            onTap: controller.navigateToMyFiis,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.support,
            icon: Icons.support_agent,
            color: _getSupportColor(),
            onTap: controller.navigateToSupport,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.packageCompletion,
            icon: Icons.task_alt,
            color: _getPackageCompletionColor(),
            onTap: controller.navigateToPackageCompletionReport,
          ),
          _buildModuleCard(
            context,
            title: AppStrings.myFeedback,
            icon: Icons.feedback,
            color: _getFeedbackColor(),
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
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: color,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 48, color: Colors.white),
                const SizedBox(height: 12),
                AppText(
                  title,
                  style: AppTextStyle.titleMedium,
                  textAlign: TextAlign.center,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Flat colors for each module card
  Color _getProfileColor() {
    return const Color(0xFF667EEA); // Indigo
  }

  Color _getTimetableColor() {
    return const Color(0xFFF5576C); // Red-Pink
  }

  Color _getCircularsColor() {
    return const Color(0xFF4FACFE); // Light Blue
  }

  Color _getAttendanceColor() {
    return const Color(0xFF43E97B); // Green
  }

  Color _getPerformanceColor() {
    return const Color(0xFFFA709A); // Pink-Red
  }

  Color _getFiisColor() {
    return const Color(0xFF30CFD0); // Turquoise
  }

  Color _getSupportColor() {
    return const Color(0xFFA8EDEA); // Light Teal
  }

  Color _getPackageCompletionColor() {
    return const Color(0xFFD299C2); // Light Purple
  }

  Color _getFeedbackColor() {
    return const Color(0xFF66A6FF); // Blue
  }
}
