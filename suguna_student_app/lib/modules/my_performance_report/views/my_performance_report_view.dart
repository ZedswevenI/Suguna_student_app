import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/resources/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../component/student_header.dart';
import '../controllers/my_performance_report_controller.dart';

class MyPerformanceReportView
    extends GetView<MyPerformanceReportController> {
  const MyPerformanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(
        title: AppStrings.myPerformanceReport,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StudentHeader(isTablet: isTablet,),
            _buildSubjectTabs(isTablet),
            Expanded(child: _buildResultCard(isTablet)),
          ],
        );
      }),
    );
  }

  // ---------------------------------------------------------------------------
  // 1️⃣ Horizontal Scrollable Subject Tabs (Dynamic)
  // ---------------------------------------------------------------------------
  Widget _buildSubjectTabs(bool isTablet) {
    return SizedBox(
      height: isTablet ? 80 : 68,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 24 : 16,
          vertical: 12,
        ),
        itemCount: controller.subjects.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final isSelected =
              controller.selectedSubjectIndex.value == index;

          return GestureDetector(
            onTap: () =>
            controller.selectedSubjectIndex.value = index,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 26 : 30,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.success
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                controller.subjects[index],
                style: TextStyle(
                  fontSize: isTablet ? 16 : 14,
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? Colors.white
                      : Colors.black87,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 2️⃣ Result Card
  // ---------------------------------------------------------------------------
  Widget _buildResultCard(bool isTablet) {
    final data = controller.selectedReport;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isTablet ? 24 : 16),
      child: Container(
        padding: EdgeInsets.all(isTablet ? 24 : 16),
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
          children: [
            _infoRow(
              leftLabel: "Test Date",
              leftValue: data['date'],
              rightLabel: "Test Title",
              rightValue: data['title'],
              isTablet: isTablet,
            ),
            const SizedBox(height: 20),

            _infoRow(
              leftLabel: "Description",
              leftValue: data['description'],
              rightLabel: "Subject",
              rightValue: data['subject'],
              isTablet: isTablet,
            ),
            const SizedBox(height: 28),

            _scoreRow(isTablet, data),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 3️⃣ Info Row (Left / Right)
  // ---------------------------------------------------------------------------
  Widget _infoRow({
    required String leftLabel,
    required String leftValue,
    required String rightLabel,
    required String rightValue,
    required bool isTablet,
  }) {
    return Row(
      children: [
        Expanded(
          child: _infoBlock(
            label: leftLabel,
            value: leftValue,
            isTablet: isTablet,
            alignEnd: false,
          ),
        ),
        Expanded(
          child: _infoBlock(
            label: rightLabel,
            value: rightValue,
            isTablet: isTablet,
            alignEnd: true,
          ),
        ),
      ],
    );
  }

  Widget _infoBlock({
    required String label,
    required String value,
    required bool isTablet,
    required bool alignEnd,
  }) {
    return Column(
      crossAxisAlignment:
      alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTablet ? 14 : 12,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            fontSize: isTablet ? 18 : 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 4️⃣ Score Row
  // ---------------------------------------------------------------------------
  Widget _scoreRow(bool isTablet, Map<String, dynamic> data) {
    return Row(
      children: [
        Expanded(
          child: _scoreBlock(
            label: "My Score / Max",
            value: data['myScore'],
            isTablet: isTablet,
            align: CrossAxisAlignment.start,
          ),
        ),
        Expanded(
          child: _scoreBlock(
            label: "Highest Score",
            value: data['highest'],
            isTablet: isTablet,
            align: CrossAxisAlignment.center,
          ),
        ),
        Expanded(
          child: _scoreBlock(
            label: "Average Score",
            value: data['average'],
            isTablet: isTablet,
            align: CrossAxisAlignment.end,
          ),
        ),
      ],
    );
  }

  Widget _scoreBlock({
    required String label,
    required String value,
    required bool isTablet,
    required CrossAxisAlignment align,
  }) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTablet ? 14 : 12,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: isTablet ? 22 : 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

}
