import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_attendance/controllers/my_attendance_controller.dart';
import '../../my_profile/views/my_profile_view.dart';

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
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 👇 TAB BAR
          _buildTabBar(isTablet: false),

          /// 👇 TAB CONTENT
          Expanded(
            child: _buildTabView(isTablet: false,context: context),
          ),
        ],
      ),
    );
  }



  Widget _buildTabView({required bool isTablet,required BuildContext context}) {
    return Obx(() {
      return IndexedStack(
        index: controller.selectedTab.value,
        children: [
          _buildAttendanceReportTab(isTablet: isTablet,context: context),
          _buildAttendancePercentageTab(isTablet: isTablet),
        ],
      );
    });
  }

  Widget _buildAttendancePercentageTab({required bool isTablet}) {
    final total = controller.attendanceByDate.values
        .fold<int>(0, (sum, list) => sum + list.length);

    final present = controller.attendanceByDate.values
        .expand((list) => list)
        .where((e) =>
    (e['status'] ?? '').toString().toLowerCase() == 'present')
        .length;

    final percent = total == 0 ? 0 : (present / total) * 100;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isTablet ? 32 : 8),
      child: Container(
        padding: EdgeInsets.all(isTablet ? 32 : 9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(Icons.percent,
                size: isTablet ? 64 : 48,
                color: AppColors.primary),
            const SizedBox(height: 12),
            Text(
              '${percent.toStringAsFixed(1)}%',
              style: TextStyle(
                fontSize: isTablet ? 42 : 32,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: percent / 100,
              minHeight: 10,
              backgroundColor: Colors.grey[200],
              valueColor:
              AlwaysStoppedAnimation(AppColors.primary),
            ),
            const SizedBox(height: 24),
            _summaryRow('Total Classes', total.toString()),
            _summaryRow('Present', present.toString()),
            _summaryRow('Absent', (total - present).toString()),
          ],
        ),
      ),
    );
  }


  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildAttendanceReportTab({required bool isTablet,required BuildContext context}) {
    if (controller.attendanceByDate.isEmpty) {
      return Center(
        child: AppText(
          AppStrings.noAttendanceRecords,
          style: AppTextStyle.bodyLarge,
          color: Colors.grey,
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: controller.attendanceByDate.entries.map((entry) {
          return _buildDateGroup(
            context,
            entry.key,
            entry.value,
            isTablet: isTablet,
          );
        }).toList(),
      ),
    );
  }




  Widget _buildTabBar({required bool isTablet}) {
    return Obx(() {
      return Container(
        margin: EdgeInsets.symmetric(
          horizontal: isTablet ? 32 : 16,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            _tabItem(
              title: 'Report',
              index: 0,
              isTablet: isTablet,
            ),
            _tabItem(
              title: 'Percentage',
              index: 1,
              isTablet: isTablet,
            ),
          ],
        ),
      );
    });
  }

  Widget _tabItem({
    required String title,
    required int index,
    required bool isTablet,
  }) {
    final isSelected = controller.selectedTab.value == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => controller.selectedTab.value = index,
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: isTablet ? 14 : 10,
          ),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize: isTablet ? 16 : 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.grey[700],
              ),
            ),
          ),
        ),
      ),
    );
  }


  // Tablet/iPad Layout
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 👇 TAB BAR
          _buildTabBar(isTablet: true),

          /// 👇 TAB CONTENT
          Expanded(
            child: _buildTabView(isTablet: true,context: context),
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
