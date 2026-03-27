import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/models/calendar_activity_model.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:intl/intl.dart';
import '../controllers/calendar_activity_controller.dart';

class CalendarActivityView extends GetView<CalendarActivityController> {
  const CalendarActivityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: 'Calendar Activity'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 48, color: AppColors.error),
                const SizedBox(height: 16),
                AppText(
                  controller.error.value,
                  style: AppTextStyle.bodyLarge,
                  color: AppColors.error,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.refreshActivities,
                  child: const Text('Try Again'),
                )
              ],
            ),
          );
        }

        if (controller.activities.isEmpty) {
          return const Center(
            child: AppText(
              'No activities found',
              style: AppTextStyle.bodyLarge,
              color: Colors.grey,
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refreshActivities,
          child: LayoutBuilder(
            builder: (context, _) {
              if (ResponsiveHelper.isTablet(context)) {
                return _buildTabletLayout(context);
              } else {
                return _buildMobileLayout(context);
              }
            },
          ),
        );
      }),
    );
  }

  /// ===============================
  /// MOBILE
  /// ===============================
  Widget _buildMobileLayout(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: controller.activities.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: _buildActivityCard(controller.activities[index], isTablet: false),
        );
      },
    );
  }

  /// ===============================
  /// TABLET
  /// ===============================
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: GridView.builder(
          padding: const EdgeInsets.all(24),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 2.5,
          ),
          itemCount: controller.activities.length,
          itemBuilder: (context, index) {
            return _buildActivityCard(controller.activities[index], isTablet: true);
          },
        ),
      ),
    );
  }

  /// ===============================
  /// ACTIVITY CARD
  /// ===============================
  Widget _buildActivityCard(CalendarActivityModel activity, {required bool isTablet}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(isTablet ? 20 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _activityIcon(activity.status),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      activity.activityName ?? 'Unnamed Activity',
                      style: isTablet ? AppTextStyle.titleMedium : AppTextStyle.bodyLarge,
                      fontWeight: FontWeight.w700,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 6),
                        Expanded(
                          child: AppText(
                            _formatDateRange(activity.startDate, activity.endDate),
                            style: AppTextStyle.bodySmall,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    if (activity.remarks != null && activity.remarks!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.info_outline, size: 14, color: Colors.grey[500]),
                            const SizedBox(width: 6),
                            Expanded(
                              child: AppText(
                                activity.remarks!,
                                style: AppTextStyle.labelLarge,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ]
                  ],
                ),
              ),
              _buildStatusBadge(activity.status),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDateRange(int? startTimestamp, int? endTimestamp) {
    if (startTimestamp == null) return 'N/A';
    
    final startDate = DateTime.fromMillisecondsSinceEpoch(startTimestamp);
    final startFormat = DateFormat('MMM dd, yyyy').format(startDate);
    
    if (endTimestamp == null) {
      return startFormat;
    }
    
    final endDate = DateTime.fromMillisecondsSinceEpoch(endTimestamp);
    final endFormat = DateFormat('MMM dd, yyyy').format(endDate);
    
    return '$startFormat - $endFormat';
  }

  Widget _buildStatusBadge(String? status) {
    Color bgColor;
    Color textColor;
    String text = status?.toUpperCase() ?? 'UNKNOWN';

    switch (status?.toUpperCase()) {
      case 'COMPLETED':
        bgColor = Colors.green.withOpacity(0.1);
        textColor = Colors.green[700]!;
        text = "Completed";

        break;
      case 'PLANNED':
        bgColor = Colors.blue.withOpacity(0.1);
        textColor = Colors.blue[700]!;
        text = "Planned";
        break;
      case 'CANCELLED':
        bgColor = Colors.red.withOpacity(0.1);
        textColor = Colors.red[700]!;
        text = "Cancelled";
        break;
      case 'IN_PROGRESS':
        bgColor = Colors.blue.withOpacity(0.1);
        textColor = Colors.blue[700]!;
        text = "In Progress";
        break;
      default:
        bgColor = Colors.grey.withOpacity(0.1);
        textColor = Colors.grey[700]!;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }

  Widget _activityIcon(String? status) {
    IconData icon;
    Color color;

    switch (status?.toUpperCase()) {
      case 'COMPLETED':
        icon = Icons.check_circle;
        color = Colors.green;
        break;
      case 'PLANNED':
        icon = Icons.event;
        color = Colors.blue;
        break;
      case 'IN_PROGRESS':
        icon = Icons.event;
        color = Colors.blue;
        break;
      case 'CANCELLED':
        icon = Icons.cancel_outlined;
        color = Colors.red;
        break;
      default:
        icon = Icons.event_note;
        color = Colors.orange;
    }

    return CircleAvatar(
      radius: 20,
      backgroundColor: color.withOpacity(0.1),
      child: Icon(icon, color: color, size: 20),
    );
  }
}
