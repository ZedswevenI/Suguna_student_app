import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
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
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (ResponsiveHelper.isTablet(context)) {
            return _buildTabletLayout(context);
          } else {
            return _buildMobileLayout(context);
          }
        },
      ),
    );
  }

  // Mobile Layout - 2 columns grid
  Widget _buildMobileLayout(BuildContext context) {
    return GridView.count(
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
          textColor: Colors.white,
          onTap: controller.navigateToMyProfile,
          isTablet: false,
        ),
        _buildModuleCard(
          context,
          title: AppStrings.myTimetable,
          icon: Icons.calendar_today,
          color: _getTimetableColor(),
          textColor: Colors.white,
          onTap: controller.navigateToMyTimetable,
          isTablet: false,
        ),
        _buildModuleCard(
          context,
          title: AppStrings.myCirculars,
          icon: Icons.notifications,
          color: _getCircularsColor(),
          textColor: Colors.white,
          onTap: controller.navigateToMyCirculars,
          isTablet: false,
        ),
        _buildModuleCard(
          context,
          title: AppStrings.myAttendance,
          icon: Icons.check_circle,
          color: _getAttendanceColor(),
          textColor: Colors.white,
          onTap: controller.navigateToMyAttendance,
          isTablet: false,
        ),
        _buildModuleCard(
          context,
          title: AppStrings.performanceReport,
          icon: Icons.assessment,
          color: _getPerformanceColor(),
          textColor: Colors.white,
          onTap: controller.navigateToMyPerformanceReport,
          isTablet: false,
        ),
        _buildModuleCard(
          context,
          title: AppStrings.myFiis,
          icon: Icons.school,
          color: _getFiisColor(),
          textColor: Colors.white,
          onTap: controller.navigateToMyFiis,
          isTablet: false,
        ),
        _buildModuleCard(
          context,
          title: AppStrings.support,
          icon: Icons.support_agent,
          color: _getSupportColor(),
          textColor: Colors.black87,
          onTap: controller.navigateToSupport,
          isTablet: false,
        ),
        _buildModuleCard(
          context,
          title: AppStrings.packageCompletion,
          icon: Icons.task_alt,
          color: _getPackageCompletionColor(),
          textColor: Colors.white,
          onTap: controller.navigateToPackageCompletionReport,
          isTablet: false,
        ),
        _buildModuleCard(
          context,
          title: AppStrings.myFeedback,
          icon: Icons.feedback,
          color: _getFeedbackColor(),
          textColor: Colors.white,
          onTap: controller.navigateToMyFeedback,
          isTablet: false,
        ),
      ],
    );
  }

  // Tablet/iPad Layout - 3 columns grid with larger cards
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: GridView.count(
          crossAxisCount: 3,
          padding: const EdgeInsets.all(32),
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
          childAspectRatio: 1.1,
          children: [
            _buildModuleCard(
              context,
              title: AppStrings.myProfile,
              icon: Icons.person,
              color: _getProfileColor(),
              textColor: Colors.white,
              onTap: controller.navigateToMyProfile,
              isTablet: true,
            ),
            _buildModuleCard(
              context,
              title: AppStrings.myTimetable,
              icon: Icons.calendar_today,
              color: _getTimetableColor(),
              textColor: Colors.white,
              onTap: controller.navigateToMyTimetable,
              isTablet: true,
            ),
            _buildModuleCard(
              context,
              title: AppStrings.myCirculars,
              icon: Icons.notifications,
              color: _getCircularsColor(),
              textColor: Colors.white,
              onTap: controller.navigateToMyCirculars,
              isTablet: true,
            ),
            _buildModuleCard(
              context,
              title: AppStrings.myAttendance,
              icon: Icons.check_circle,
              color: _getAttendanceColor(),
              textColor: Colors.white,
              onTap: controller.navigateToMyAttendance,
              isTablet: true,
            ),
            _buildModuleCard(
              context,
              title: AppStrings.performanceReport,
              icon: Icons.assessment,
              color: _getPerformanceColor(),
              textColor: Colors.white,
              onTap: controller.navigateToMyPerformanceReport,
              isTablet: true,
            ),
            _buildModuleCard(
              context,
              title: AppStrings.myFiis,
              icon: Icons.school,
              color: _getFiisColor(),
              textColor: Colors.white,
              onTap: controller.navigateToMyFiis,
              isTablet: true,
            ),
            _buildModuleCard(
              context,
              title: AppStrings.support,
              icon: Icons.support_agent,
              color: _getSupportColor(),
              textColor: Colors.black87,
              onTap: controller.navigateToSupport,
              isTablet: true,
            ),
            _buildModuleCard(
              context,
              title: AppStrings.packageCompletion,
              icon: Icons.task_alt,
              color: _getPackageCompletionColor(),
              textColor: Colors.white,
              onTap: controller.navigateToPackageCompletionReport,
              isTablet: true,
            ),
            _buildModuleCard(
              context,
              title: AppStrings.myFeedback,
              icon: Icons.feedback,
              color: _getFeedbackColor(),
              textColor: Colors.white,
              onTap: controller.navigateToMyFeedback,
              isTablet: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    Color? textColor,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    final defaultTextColor = textColor ?? Colors.black87;
    return Card(
      elevation: isTablet ? 6 : 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(isTablet ? 16 : 12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(isTablet ? 16 : 12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(isTablet ? 16 : 12),
            color: color,
          ),
          child: Padding(
            padding: EdgeInsets.all(isTablet ? 24 : 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: isTablet ? 72 : 48, color: defaultTextColor),
                SizedBox(height: isTablet ? 16 : 12),
                AppText(
                  title,
                  style: isTablet
                      ? AppTextStyle.titleLarge
                      : AppTextStyle.titleMedium,
                  textAlign: TextAlign.center,
                  color: defaultTextColor,
                  fontWeight: FontWeight.w600,
                  fontSize: isTablet ? 20 : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Flat colors for each module card using the provided color palette
  Color _getProfileColor() {
    return const Color(0xFFFB7A3E3); // Dark Blue-Gray
  }

  Color _getTimetableColor() {
    return const Color(0xFF4E61D3); // Blue-Gray
  }

  Color _getCircularsColor() {
    return const Color(0xFF8F0177); // Dark Magenta
  }

  Color _getAttendanceColor() {
    return const Color(0xFF8CA9FF); // Light Blue
  }

  Color _getPerformanceColor() {
    return const Color(0xFF2D3C59); // Dark Blue/Navy
  }

  Color _getFiisColor() {
    return const Color(0xFF94A378); // Sage Green
  }

  Color _getSupportColor() {
    return const Color(0xFFE5BA41); // Gold/Yellow
  }

  Color _getPackageCompletionColor() {
    return const Color(0xFFD1855C); // Coral/Orange
  }

  Color _getFeedbackColor() {
    return const Color(0xFF5A9CB5); // Blue
  }
}
