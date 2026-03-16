import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_attendance/controllers/my_attendance_controller.dart';

import '../../../main.dart';

class MyAttendanceView extends GetView<MyAttendanceController> {
  const MyAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // controller.loadAttendance(date)
      controller.loadAttendance(controller.selectedDate.value);
      controller.loadSummary(controller.selectedDate.value);
    });
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myAttendance),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ResponsiveHelper.isTablet(context)
            ? _buildTabletLayout(context)
            : _buildMobileLayout(context);
      }),
    );
  }

  // ================= MOBILE =================

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildDateSelector(),
        _buildTabBar(isTablet: false),
        Expanded(
          child: _buildTabView(isTablet: false),
        ),
      ],
    );
  }

  // ================= TABLET =================

  Widget _buildTabletLayout(BuildContext context) {
    return Column(
      children: [
        _buildDateSelector(),
        _buildTabBar(isTablet: true),
        Expanded(
          child: _buildTabView(isTablet: true),
        ),
      ],
    );
  }

  // ================= DATE SELECTOR =================

  Widget _buildDateSelector() {
    return Obx(() {
      final date = controller.selectedDate.value;

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Previous Day
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () {
                final newDate = date.subtract(const Duration(days: 1));
                controller.selectedDate.value = newDate;
                controller.loadAttendance(newDate);
              },
            ),

            /// Date Display + Picker
            GestureDetector(
              onTap: () async {
                final picked = await showDatePicker(
                  context: navigatorKey.currentContext!,
                  initialDate: date,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );

                if (picked != null) {
                  controller.selectedDate.value = picked;
                  controller.loadAttendance(picked);
                }
              },
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    "${date.day}/${date.month}/${date.year}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            /// Next Day (Disable future date)
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: date.isBefore(DateTime.now())
                  ? () {
                final newDate = date.add(const Duration(days: 1));
                controller.selectedDate.value = newDate;
                controller.loadAttendance(newDate);
              }
                  : null,
            ),
          ],
        ),
      );
    });
  }

  // ================= TAB VIEW =================

  Widget _buildTabView({required bool isTablet}) {
    return Obx(() {
      return IndexedStack(
        index: controller.selectedTab.value,
        children: [
          _buildAttendanceReportTab(isTablet: isTablet),
          _buildAttendancePercentageTab(isTablet: isTablet),
        ],
      );
    });
  }

  // ================= REPORT TAB =================

  Widget _buildAttendanceReportTab({required bool isTablet}) {
    if (controller.attendanceList.isEmpty) {
      return Center(
        child: AppText(
          AppStrings.noAttendanceRecords,
          style: AppTextStyle.bodyLarge,
          color: Colors.grey,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.attendanceList.length,
      itemBuilder: (context, index) {
        final record = controller.attendanceList[index];
        return _buildAttendanceEntry(record, isTablet: isTablet);
      },
    );
  }

  // ================= PERCENTAGE TAB =================

  Widget _buildAttendancePercentageTab({required bool isTablet}) {

    if(controller.summaryData == null) {
      return CircularProgressIndicator();
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(20),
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
              '${controller.summaryData?['attendancePercentage'].toStringAsFixed(1)}%',
              style: TextStyle(
                fontSize: isTablet ? 42 : 32,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: double.parse(controller.summaryData!['attendancePercentage'].toString()),
              minHeight: 10,
              backgroundColor: Colors.grey[200],
              valueColor:
              AlwaysStoppedAnimation(AppColors.primary),
            ),
            const SizedBox(height: 24),
            _summaryRow('Total Classes', controller.summaryData!['totalPeriods']!.toString()),
            _summaryRow('Present', controller.summaryData!['present']!.toString()),
            _summaryRow('Absent', controller.summaryData!['absent']!.toString()),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.grey)),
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

  // ================= ATTENDANCE ENTRY =================

  Widget _buildAttendanceEntry(
      Map<String, dynamic> record,
      {required bool isTablet}) {
    final bool isPresent =
        (record['status'] ?? '')
            .toString()
            .toUpperCase() ==
            'PRESENT';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _buildInfoRow(
                  icon: Icons.person_outline,
                  label: AppStrings.faculty,
                  value: record['faculty'] ?? '-',
                  isTablet: isTablet,
                  isBold: true,
                ),
              ),
              _buildStatusChip(
                isPresent: isPresent,
                isTablet: isTablet,
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildInfoRow(
            icon: Icons.menu_book_outlined,
            label: "Topic",
            value: record['topic'] ?? '-',
            isTablet: isTablet,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoRow(
                icon: Icons.calendar_today_outlined,
                label: "Period",
                value: "Period ${record['period'] ?? '-'}",
                isTablet: isTablet,
              ),
              _buildInfoRow(
                icon: Icons.timer,
                label: "Time",
                value: "${record['time'] ?? '-'}",
                isTablet: isTablet,
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildInfoRow(
            icon: Icons.menu_book_outlined,
            label: "Remarks",
            value: record['remarks'] ?? '-',
            isTablet: isTablet,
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
      padding: const EdgeInsets.symmetric(
          vertical: 6, horizontal: 14),
      decoration: BoxDecoration(
        color: isPresent
            ? Colors.green.withOpacity(0.15)
            : Colors.red.withOpacity(0.15),
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Text(
        isPresent
            ? AppStrings.present
            : AppStrings.absent,
        style: TextStyle(
          fontSize: isTablet ? 14 : 12,
          fontWeight: FontWeight.w600,
          color:
          isPresent ? Colors.green : Colors.red,
        ),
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
      children: [
        Icon(icon,
            size: isTablet ? 20 : 18,
            color: Colors.grey[600]),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: isTablet ? 14 : 12,
                color: Colors.grey[600],
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: isTablet ? 16 : 14,
                fontWeight: isBold
                    ? FontWeight.w600
                    : FontWeight.normal,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ================= TAB BAR =================

  Widget _buildTabBar({required bool isTablet}) {
    return Obx(() {
      return Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius:
          BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            _tabItem('Report', 0, isTablet),
            _tabItem('Percentage', 1, isTablet),
          ],
        ),
      );
    });
  }

  Widget _tabItem(
      String title, int index, bool isTablet) {
    final isSelected =
        controller.selectedTab.value ==
            index;

    return Expanded(
      child: GestureDetector(
        onTap: () =>
        controller.selectedTab.value =
            index,
        child: Container(
          padding:
          const EdgeInsets.symmetric(
              vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : Colors.transparent,
            borderRadius:
            BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize:
                isTablet ? 16 : 14,
                fontWeight:
                FontWeight.w600,
                color: isSelected
                    ? Colors.white
                    : Colors.grey[700],
              ),
            ),
          ),
        ),
      ),
    );
  }
}