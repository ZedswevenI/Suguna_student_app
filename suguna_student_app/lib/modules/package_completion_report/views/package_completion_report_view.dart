import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/component/student_header.dart';
import 'package:suguna_student_app/modules/package_completion_report/controllers/package_completion_report_controller.dart';

import '../../../core/routes/route_config.dart';

class PackageCompletionReportView
    extends GetView<PackageCompletionReportController> {
  const PackageCompletionReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.packageCompletionReport),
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
    return Obx(() {
      if (controller.packageList.isEmpty) {
        return const Center(
          child: Text("No Packages Available"),
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: controller.packageList.length,
        itemBuilder: (_, index) {
          final pkg = controller.packageList[index];
          final packageData = pkg['package'];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  packageData['title'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  packageData['subjectName'] ?? '',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () async {
                    final url = packageData['attachmentUrl'];

                    final filePath =
                    await controller.openPackagePdf(url);

                    if (filePath != null) {
                      RouteConfig.router.pushNamed(
                        'pdfViewer',
                        extra: filePath,
                      );
                    }
                  },
                  child: const Text("View Report"),
                )
              ],
            ),
          );
        },
      );
    }).marginOnly(top: 16);
  }

  // Tablet/iPad Layout
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header Section
              _buildHeader(context, isTablet: true),
              const SizedBox(height: 56),
              // Study Package Completion Report Button
              _buildPackageListTablet(context)
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPackageListTablet(BuildContext context) {
    return Obx(() {
      if (controller.packageList.isEmpty) {
        return const Center(child: Text("No Packages Available"));
      }

      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 64),
        itemCount: controller.packageList.length,
        itemBuilder: (_, index) {
          final pkg = controller.packageList[index];
          final packageData = pkg['package'];

          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        packageData['title'] ?? '',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        packageData['subjectName'] ?? '',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final url = packageData['attachmentUrl'];
                    final filePath =
                    await controller.openPackagePdf(url);

                    if (filePath != null) {
                      context.push('/pdf-viewer', extra: filePath);
                    }
                  },
                  child: const Text("View PDF"),
                )
              ],
            ),
          );
        },
      );
    });
  }

  Widget _buildHeader(BuildContext context, {required bool isTablet}) {
    return StudentHeader(isTablet: isTablet);
  }
}
