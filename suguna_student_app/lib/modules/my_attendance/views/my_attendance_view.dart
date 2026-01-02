import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_attendance/controllers/my_attendance_controller.dart';

class MyAttendanceView extends GetView<MyAttendanceController> {
  const MyAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myAttendance),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return LayoutBuilder(
          builder: (context, constraints) {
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

  // Mobile Layout
  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          _buildHeader(context, isTablet: false),
          // Title Section
          _buildTitle(context, isTablet: false),
          // Attendance Records
          if (controller.attendanceByDate.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: AppText(
                  AppStrings.noAttendanceRecords,
                  style: AppTextStyle.bodyLarge,
                  color: Colors.grey,
                ),
              ),
            )
          else
            ...controller.attendanceByDate.entries.map((entry) {
              return _buildDateGroup(
                context,
                entry.key,
                entry.value,
                isTablet: false,
              );
            }),
        ],
      ),
    );
  }

  // Tablet/iPad Layout
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              _buildHeader(context, isTablet: true),
              // Title Section
              _buildTitle(context, isTablet: true),
              // Attendance Records
              if (controller.attendanceByDate.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(48),
                  child: Center(
                    child: AppText(
                      AppStrings.noAttendanceRecords,
                      style: AppTextStyle.bodyLarge,
                      color: Colors.grey,
                      fontSize: 20,
                    ),
                  ),
                )
              else
                ...controller.attendanceByDate.entries.map((entry) {
                  return _buildDateGroup(
                    context,
                    entry.key,
                    entry.value,
                    isTablet: true,
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, {required bool isTablet}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 32 : 16),
      child: isTablet
          ? Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.backgroundLight,
                    border: Border.all(color: Colors.lightBlue[300]!, width: 2),
                  ),
                  child: Icon(Icons.school, size: 45, color: AppColors.accent),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Obx(
                    () => AppText(
                      controller.studentName.value,
                      style: AppTextStyle.titleLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontSize: 22,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText(
                      AppStrings.enrolmentNo,
                      style: AppTextStyle.labelMedium,
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                    const SizedBox(height: 4),
                    Obx(
                      () => AppText(
                        controller.enrolmentNo.value,
                        style: AppTextStyle.bodyLarge,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 32),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText(
                      AppStrings.batchCode,
                      style: AppTextStyle.labelMedium,
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                    const SizedBox(height: 4),
                    Obx(
                      () => AppText(
                        controller.batchCode.value,
                        style: AppTextStyle.bodyLarge,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.backgroundLight,
                        border: Border.all(
                          color: AppColors.accentLight,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.school,
                        size: 35,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Obx(
                        () => Text(
                          controller.studentName.value,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.enrolmentNo,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Obx(
                          () => Text(
                            controller.enrolmentNo.value,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          AppStrings.batchCode,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Obx(
                          () => Text(
                            controller.batchCode.value,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _buildTitle(BuildContext context, {required bool isTablet}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: isTablet ? 32 : 16),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(
              text: 'my',
              style: TextStyle(
                fontSize: isTablet ? 32 : 24,
                fontStyle: FontStyle.italic,
                color: Colors.grey[800],
                fontWeight: FontWeight.w500,
              ),
            ),
            TextSpan(
              text: 'ATTENDANCE',
              style: TextStyle(
                fontSize: isTablet ? 40 : 28,
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateGroup(
    BuildContext context,
    String date,
    List<Map<String, dynamic>> attendanceRecords, {
    required bool isTablet,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Date Header
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            vertical: isTablet ? 16 : 12,
            horizontal: isTablet ? 32 : 16,
          ),
          color: AppColors.primary,
          child: Text(
            date,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isTablet ? 20 : 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        // Attendance Entries
        Padding(
          padding: EdgeInsets.all(isTablet ? 32 : 16),
          child: Column(
            children: [
              ...attendanceRecords.map((record) {
                return _buildAttendanceEntry(
                  context,
                  record,
                  isTablet: isTablet,
                );
              }),
            ],
          ),
        ),
        SizedBox(height: isTablet ? 24 : 16),
      ],
    );
  }

  Widget _buildAttendanceEntry(
    BuildContext context,
    Map<String, dynamic> record, {
    required bool isTablet,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: isTablet ? 20 : 16),
      padding: EdgeInsets.all(isTablet ? 24 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildInfoItem(
                context,
                label: AppStrings.faculty,
                value: record['faculty'] ?? '',
                isBold: true,
                isTablet: isTablet,
              ),
              SizedBox(width: isTablet ? 32 : 24),
              _buildInfoItem(
                context,
                label: AppStrings.venue,
                value: record['venue'] ?? '',
                isBold: true,
                isTablet: isTablet,
              ),
            ],
          ),
          SizedBox(height: isTablet ? 16 : 12),
          Row(
            children: [
              _buildInfoItem(
                context,
                label: AppStrings.time,
                value: record['time'] ?? '',
                isTablet: isTablet,
              ),
              SizedBox(width: isTablet ? 32 : 24),
              _buildInfoItem(
                context,
                label: AppStrings.presentAbsent,
                value: record['status'] ?? AppStrings.na,
                isRed: true,
                isTablet: isTablet,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(
    BuildContext context, {
    required String label,
    required String value,
    bool isBold = false,
    bool isRed = false,
    bool isTablet = false,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTablet ? 16 : 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: isTablet ? 18 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isRed ? Colors.red : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
