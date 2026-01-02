import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/modules/my_performance_report/controllers/my_performance_report_controller.dart';

class MyPerformanceReportView extends GetView<MyPerformanceReportController> {
  const MyPerformanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(
        title: 'My Performance Report',
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.performanceData.isEmpty) {
          return const Center(child: Text('No performance data available'));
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
                title: Text(item['subject'] ?? ''),
                subtitle: Text('Score: ${item['score']}'),
                trailing: Chip(
                  label: Text(item['grade'] ?? ''),
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

