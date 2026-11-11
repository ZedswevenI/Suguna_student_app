import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_keyboard.dart';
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
        return const Align(
          alignment: Alignment.topLeft,
          child: Text("No Packages Available"),
        ).paddingSymmetric(horizontal: 24);
      }

      return ListView.builder(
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
                  onPressed: () => _openPackage(context, packageData),
                  child: const Text("View file"),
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
    return Align(
      alignment: Alignment.topLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
        return const Text("No Packages Available")
            .paddingSymmetric(horizontal: 64);
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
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
                  onPressed: () => _openPackage(context, packageData),
                  child: const Text("View PDF"),
                )
              ],
            ),
          );
        },
      );
    });
  }

  /// Opens the package PDF, asking for its password first when one is set.
  Future<void> _openPackage(
      BuildContext context, Map<String, dynamic> packageData) async {
    final url = packageData['attachmentUrl'];
    final password = (packageData['password'] ?? '').toString();

    if (password.isNotEmpty) {
      final unlocked = await _showPasswordDialog(context, password);
      if (!unlocked) return;
    }

    RouteConfig.router.pushNamed('pdfViewer', extra: url);
  }

  Future<bool> _showPasswordDialog(
      BuildContext context, String password) async {
    final textController = TextEditingController();
    String? errorText;
    bool obscure = true;

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) {
          void submit() {
            if (textController.text.trim() == password) {
              Navigator.pop(ctx, true);
            } else {
              setState(() => errorText = 'Incorrect password');
            }
          }

          // Password is typed on the in-dialog keyboard — no TextField, so
          // the OS keyboard never opens.
          return AlertDialog(
            title: const Text('Enter password'),
            content: SizedBox(
              width: 560,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: KeyboardInputBox(
                          controller: textController,
                          hint: 'Password',
                          icon: Icons.lock_outline_rounded,
                          obscure: obscure,
                          fontSize: 18,
                        ),
                      ),
                      IconButton(
                        tooltip: obscure ? 'Show' : 'Hide',
                        icon: Icon(
                            obscure ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => obscure = !obscure),
                      ),
                    ],
                  ),
                  if (errorText != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          errorText!,
                          style: const TextStyle(
                              color: Color(0xFFDC2626), fontSize: 12),
                        ),
                      ),
                    ),
                  const SizedBox(height: 12),
                  AppKeyboard(
                    onKey: (k) {
                      applyKeyboardKey(textController, k);
                      if (errorText != null) setState(() => errorText = null);
                    },
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(onPressed: submit, child: const Text('Open')),
            ],
          );
        },
      ),
    );
    return result ?? false;
  }

  Widget _buildHeader(BuildContext context, {required bool isTablet}) {
    return StudentHeader(isTablet: isTablet);
  }
}
