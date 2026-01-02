import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_fiis/controllers/my_fiis_controller.dart';

class MyFiisView extends GetView<MyFiisController> {
  const MyFiisView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myFiis),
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
    if (controller.fiisData.isEmpty) {
      return Center(child: AppText(AppStrings.noFiisData));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.fiisData.length,
      itemBuilder: (context, index) {
        final item = controller.fiisData[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.school),
            title: AppText(item['title'] ?? '', style: AppTextStyle.bodyMedium),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  item['description'] ?? '',
                  style: AppTextStyle.bodySmall,
                ),
                const SizedBox(height: 4),
                Chip(
                  label: AppText(
                    item['status'] ?? '',
                    style: AppTextStyle.bodySmall,
                  ),
                  backgroundColor: item['status'] == AppStrings.active
                      ? Colors.green.withValues(alpha: 0.2)
                      : Colors.grey.withValues(alpha: 0.2),
                ),
              ],
            ),
            isThreeLine: true,
          ),
        );
      },
    );
  }

  // Tablet/iPad Layout
  Widget _buildTabletLayout(BuildContext context) {
    if (controller.fiisData.isEmpty) {
      return Center(
        child: AppText(
          AppStrings.noFiisData,
          style: AppTextStyle.bodyLarge,
          fontSize: 20,
        ),
      );
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: ListView.builder(
          padding: const EdgeInsets.all(48),
          itemCount: controller.fiisData.length,
          itemBuilder: (context, index) {
            final item = controller.fiisData[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                leading: const Icon(Icons.school, size: 32),
                title: AppText(
                  item['title'] ?? '',
                  style: AppTextStyle.bodyMedium,
                  fontSize: 20,
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    AppText(
                      item['description'] ?? '',
                      style: AppTextStyle.bodySmall,
                      fontSize: 18,
                    ),
                    const SizedBox(height: 8),
                    Chip(
                      label: AppText(
                        item['status'] ?? '',
                        style: AppTextStyle.bodySmall,
                        fontSize: 16,
                      ),
                      backgroundColor: item['status'] == AppStrings.active
                          ? Colors.green.withValues(alpha: 0.2)
                          : Colors.grey.withValues(alpha: 0.2),
                    ),
                  ],
                ),
                isThreeLine: true,
              ),
            );
          },
        ),
      ),
    );
  }
}
