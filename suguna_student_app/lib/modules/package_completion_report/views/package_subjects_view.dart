
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/main.dart';
import '../../../core/resources/app_strings.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../controllers/package_completion_report_controller.dart';

class PackageSubjectsView extends GetView<PackageCompletionReportController> {
  const PackageSubjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: AppStrings.packageCompletionReport),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.subjects.isEmpty) {
          return const Center(child: Text("No subjects available"));
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              return _buildTabletView();
            } else {
              return _buildMobileView();
            }
          },
        );
      }),
    );
  }

  /// Mobile list view
  Widget _buildMobileView() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.subjects.length,
      itemBuilder: (context, index) {
        final subject = controller.subjects[index];

        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.menu_book, color: Colors.blue),
            title: Text(subject['subjectName'] ?? ''),
            trailing: CircleAvatar(
              radius: 14,
              child: Text("${subject['packageCount']}"),
            ),
            onTap: () {
              controller.loadData(subject['subjectId']);
              navigatorKey.currentContext?.push(AppRoutes.packageCompletionReport);
            },
          ),
        );
      },
    );
  }

  /// Tablet grid view
  Widget _buildTabletView() {
    return GridView.builder(
      padding: const EdgeInsets.all(24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.6,
      ),
      itemCount: controller.subjects.length,
      itemBuilder: (context, index) {
        final subject = controller.subjects[index];

        return GestureDetector(
          onTap: () {
            controller.loadData(subject['subjectId']);
            navigatorKey.currentContext?.push(AppRoutes.packageCompletionReport);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                )
              ],
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.menu_book, size: 40, color: Colors.blue),
                const SizedBox(height: 12),
                Text(
                  subject['subjectName'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text("${subject['packageCount']} Packages"),
              ],
            ),
          ),
        );
      },
    );
  }
}