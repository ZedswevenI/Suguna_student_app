import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/modules/my_performance_report/controllers/my_performance_report_controller.dart';

class MyPerformanceReportView extends GetView<MyPerformanceReportController> {
  const MyPerformanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Performance Report'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.home),
        ),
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

