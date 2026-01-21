import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import '../controllers/student_activity_controller.dart';

class StudentActivityView extends GetView<StudentActivityController> {
  const StudentActivityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: 'Student Activity'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.activityByDate.isEmpty) {
          return const Center(
            child: AppText(
              'No activities found',
              style: AppTextStyle.bodyLarge,
              color: Colors.grey,
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, _) {
            if (ResponsiveHelper.isTablet(context)) {
              return _buildTabletLayout(context);
            } else {
              return _buildMobileLayout(context);
            }
          },
        );
      }),
    );
  }

  /// ===============================
  /// MOBILE
  /// ===============================
  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: controller.activityByDate.entries.map((entry) {
          return _buildDateGroup(
            context,
            entry.key,
            entry.value,
            isTablet: false,
          );
        }).toList(),
      ),
    );
  }

  /// ===============================
  /// TABLET
  /// ===============================
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: SingleChildScrollView(
          child: Column(
            children: controller.activityByDate.entries.map((entry) {
              return _buildDateGroup(
                context,
                entry.key,
                entry.value,
                isTablet: true,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  /// ===============================
  /// DATE GROUP
  /// ===============================
  Widget _buildDateGroup(
      BuildContext context,
      String date,
      List<Map<String, dynamic>> activities, {
        required bool isTablet,
      }) {
    return Padding(
      padding: EdgeInsets.only(
        top: isTablet ? 24 : 16,
        bottom: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Date pill
          Padding(
            padding:
            EdgeInsets.symmetric(horizontal: isTablet ? 32 : 16),
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: isTablet ? 10 : 8,
                horizontal: isTablet ? 20 : 16,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                date,
                style: TextStyle(
                  fontSize: isTablet ? 18 : 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Padding(
            padding:
            EdgeInsets.symmetric(horizontal: isTablet ? 32 : 16),
            child: Column(
              children: activities.map((activity) {
                return _buildActivityCard(
                  activity,
                  isTablet: isTablet,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  /// ===============================
  /// ACTIVITY CARD
  /// ===============================
  Widget _buildActivityCard(
      Map<String, dynamic> activity, {
        required bool isTablet,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(isTablet ? 20 : 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _activityIcon(activity['type']),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['title'] ?? '',
                  style: TextStyle(
                    fontSize: isTablet ? 16 : 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  activity['description'] ?? '',
                  style: TextStyle(
                    fontSize: isTablet ? 14 : 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  activity['time'] ?? '',
                  style: TextStyle(
                    fontSize: isTablet ? 12 : 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ===============================
  /// ICON BY ACTIVITY TYPE
  /// ===============================
  Widget _activityIcon(String? type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'assignment':
        icon = Icons.assignment_turned_in;
        color = Colors.green;
        break;
      case 'quiz':
        icon = Icons.quiz;
        color = Colors.orange;
        break;
      case 'class':
        icon = Icons.video_camera_front;
        color = Colors.blue;
        break;
      default:
        icon = Icons.notifications;
        color = Colors.grey;
    }

    return CircleAvatar(
      radius: 22,
      backgroundColor: color.withOpacity(0.15),
      child: Icon(icon, color: color),
    );
  }
}
