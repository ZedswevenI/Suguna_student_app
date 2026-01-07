import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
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

  Widget _buildDateGroup(
      BuildContext context,
      String date,
      List<Map<String, dynamic>> attendanceRecords, {
        required bool isTablet,
      }) {
    return Padding(
      padding: EdgeInsets.only(
        top: isTablet ? 24 : 16,
        bottom: isTablet ? 16 : 2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date pill
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 32 : 16,
            ),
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
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 32 : 16,
            ),
            child: Column(
              children: attendanceRecords.map((record) {
                return _buildAttendanceEntry(
                  context,
                  record,
                  isTablet: isTablet,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip({
    required bool isPresent,
    required bool isTablet,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: isTablet ? 6 : 4,
        horizontal: isTablet ? 14 : 12,
      ),
      decoration: BoxDecoration(
        color: isPresent
            ? Colors.green.withOpacity(0.15)
            : Colors.red.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isPresent ? AppStrings.present : AppStrings.absent,
        style: TextStyle(
          fontSize: isTablet ? 14 : 12,
          fontWeight: FontWeight.w600,
          color: isPresent ? Colors.green : Colors.red,
        ),
      ),
    );
  }


  Widget _buildAttendanceEntry(
      BuildContext context,
      Map<String, dynamic> record, {
        required bool isTablet,
      }) {
    final bool isPresent =
        (record['status'] ?? '').toString().toLowerCase() == 'present';

    return Container(
      margin: EdgeInsets.only(bottom: isTablet ? 20 : 8),
      padding: EdgeInsets.all(isTablet ? 20 : 12),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Faculty + Status
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildInfoRow(
                  icon: Icons.person_outline,
                  label: AppStrings.faculty,
                  value: record['faculty'] ?? '',
                  isTablet: isTablet,
                  isBold: true,
                ),
              ),
              _buildInfoRow(
                icon: Icons.access_time,
                label: AppStrings.time,
                value: record['time'] ?? '',
                isTablet: isTablet,
              )
            ],
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _buildInfoRow(
                  icon: Icons.location_on_outlined,
                  label: AppStrings.venue,
                  value: record['venue'] ?? '',
                  isTablet: isTablet,
                ),
              ),
              _buildStatusChip(
                isPresent: isPresent,
                isTablet: isTablet,
              ),
            ],
          )

        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required bool isTablet,
    bool isBold = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: isTablet ? 20 : 18,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(

              label,
              style: TextStyle(
                fontSize: isTablet ? 14 : 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                fontSize: isTablet ? 16 : 14,
                fontWeight:
                isBold ? FontWeight.w600 : FontWeight.normal,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ],
    );
  }

}
