import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/modules/my_fiis/controllers/my_fiis_controller.dart';

class MyFiisView extends GetView<MyFiisController> {
  const MyFiisView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My FIIS'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.home),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.fiisData.isEmpty) {
          return const Center(child: Text('No FIIS data available'));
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
                title: Text(item['title'] ?? ''),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['description'] ?? ''),
                    const SizedBox(height: 4),
                    Chip(
                      label: Text(item['status'] ?? ''),
                      backgroundColor: item['status'] == 'Active'
                          ? Colors.green.withOpacity(0.2)
                          : Colors.grey.withOpacity(0.2),
                    ),
                  ],
                ),
                isThreeLine: true,
              ),
            );
          },
        );
      }),
    );
  }
}

