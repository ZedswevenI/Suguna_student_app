import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_performance_report/controllers/my_performance_report_controller.dart';

class MyPerformanceReportView extends GetView<MyPerformanceReportController> {
  const MyPerformanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(
        title: AppStrings.myPerformanceReport,
      ),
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
    if (controller.performanceData.isEmpty) {
      return Center(
        child: AppText(
          AppStrings.noPerformanceData,
          style: AppTextStyle.bodyLarge,
          color: Colors.grey,
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.performanceData.length,
      itemBuilder: (context, index) {
        final item = controller.performanceData[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.assessment),
            title: AppText(
              item['subject'] ?? '',
              style: AppTextStyle.bodyMedium,
            ),
            subtitle: AppText(
              '${AppStrings.score}: ${item['score']}',
              style: AppTextStyle.bodySmall,
            ),
            trailing: Chip(
              label: AppText(
                item['grade'] ?? '',
                style: AppTextStyle.bodySmall,
              ),
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            ),
          ),
        );
      },
    );
  }

  // Tablet/iPad Layout
  Widget _buildTabletLayout(BuildContext context) {
    if (controller.performanceData.isEmpty) {
      return Center(
        child: AppText(
          AppStrings.noPerformanceData,
          style: AppTextStyle.bodyLarge,
          color: Colors.grey,
          fontSize: 20,
        ),
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: ListView.builder(
          padding: const EdgeInsets.all(48),
          itemCount: controller.performanceData.length,
          itemBuilder: (context, index) {
            final item = controller.performanceData[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                leading: const Icon(Icons.assessment, size: 32),
                title: AppText(
                  item['subject'] ?? '',
                  style: AppTextStyle.bodyMedium,
                  fontSize: 20,
                ),
                subtitle: AppText(
                  '${AppStrings.score}: ${item['score']}',
                  style: AppTextStyle.bodySmall,
                  fontSize: 18,
                ),
                trailing: Chip(
                  label: AppText(
                    item['grade'] ?? '',
                    style: AppTextStyle.bodySmall,
                    fontSize: 16,
                  ),
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

