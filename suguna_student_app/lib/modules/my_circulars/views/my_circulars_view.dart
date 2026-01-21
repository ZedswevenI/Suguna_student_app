import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_rich_text.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_circulars/controllers/my_circulars_controller.dart';

import '../../../core/routes/app_routes.dart';

class MyCircularsView extends GetView<MyCircularsController> {
  const MyCircularsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myCirculars),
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
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          _buildHeader(context, isTablet: false),
          // Circulars Content
          if (controller.circularsByDate.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: AppText(
                  AppStrings.noCircularsAvailable,
                  style: AppTextStyle.bodyLarge,
                  color: Colors.grey,
                ),
              ),
            )
          else
            ...controller.circularsByDate.entries.toList().map((entry) {
              return _buildDateGroup(
                context,
                entry.key,
                entry.value,
                isTablet: false,
              );
            }),
        ],
      ),
    );
  }

  // Tablet/iPad Layout
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              _buildHeader(context, isTablet: true),
              // Circulars Content
              if (controller.circularsByDate.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(48),
                  child: Center(
                    child: AppText(
                      AppStrings.noCircularsAvailable,
                      style: AppTextStyle.bodyLarge,
                      color: Colors.grey,
                      fontSize: 20,
                    ),
                  ),
                )
              else
                ...controller.circularsByDate.entries.toList().map((entry) {
                  return _buildDateGroup(
                    context,
                    entry.key,
                    entry.value,
                    isTablet: true,
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, {required bool isTablet}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 32 : 16),
      child: isTablet
          ? Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.backgroundLight,
                    border: Border.all(color: Colors.lightBlue[300]!, width: 2),
                  ),
                  child: Icon(
                    Icons.school,
                    size: 40,
                    color: Colors.lightBlue[600],
                  ),
                ),
                const SizedBox(width: 16),
                Obx(
                  () => AppText(
                    controller.studentName.value,
                    style: AppTextStyle.titleLarge,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    fontSize: 22,
                  ),
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText(
                      AppStrings.enrolmentNo,
                      style: AppTextStyle.labelMedium,
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                    const SizedBox(height: 4),
                    Obx(
                      () => AppText(
                        controller.enrolmentNo.value,
                        style: AppTextStyle.bodyLarge,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 32),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText(
                      AppStrings.batchCode,
                      style: AppTextStyle.labelMedium,
                      color: Colors.grey[600],
                      fontSize: 16,
                    ),
                    const SizedBox(height: 4),
                    Obx(
                      () => AppText(
                        controller.batchCode.value,
                        style: AppTextStyle.bodyLarge,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.backgroundLight,
                        border: Border.all(
                          color: AppColors.accentLight,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.school,
                        size: 28,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Obx(
                        () => Text(
                          controller.studentName.value,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.enrolmentNo,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Obx(
                          () => Text(
                            controller.enrolmentNo.value,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          AppStrings.batchCode,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Obx(
                          () => Text(
                            controller.batchCode.value,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
    );
  }


  Widget _buildDateGroup(
      BuildContext context,
      String date,
      List<Map<String, dynamic>> circulars, {
        required bool isTablet,
      }) {
    return Padding(
      padding: EdgeInsets.only(
        top: isTablet ? 24 : 16,
        bottom: isTablet ? 16 : 12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date header (modern pill)
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 32 : 16,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: isTablet ? 10 : 8,
                horizontal: isTablet ? 20 : 16,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: AppText(
                date,
                style: AppTextStyle.titleMedium,
                color: AppColors.primary,
                fontSize: isTablet ? 18 : null,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Padding(
            padding: EdgeInsets.only(
              left: isTablet ? 40 : 20,
              right: isTablet ? 40 : 16,
            ),
            child: Column(
              children: circulars.asMap().entries.map((entry) {
                return _buildCircularEntry(
                  context,
                  entry.value,
                  isLast: entry.key == circulars.length - 1,
                  isTablet: isTablet,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularEntry(
      BuildContext context,
      Map<String, dynamic> circular, {
        required bool isLast,
        required bool isTablet,
      }) {
    final circularId = circular['id']?.toString() ?? '';
    if (circularId.isEmpty) return const SizedBox.shrink();

    return Obx(() {
      final isRead = controller.isRead(circularId);
      return InkWell(
        onTap: (){
          context.push(AppRoutes.viewCirculars);
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline + dot
            Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isRead
                        ? Colors.green
                        : AppColors.primary,
                  ),
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: isTablet ? 110 : 90,
                    color: Colors.grey.shade300,
                  ),
              ],
            ),

            const SizedBox(width: 16),

            // Card
            Expanded(
              child: Container(
                margin: EdgeInsets.only(
                  bottom: isTablet ? 24 : 16,
                ),
                padding: EdgeInsets.all(isTablet ? 20 : 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      circular['description'] ??
                          AppStrings.description,
                      style: AppTextStyle.bodyMedium,
                      fontSize: isTablet ? 18 : null,
                      color: AppColors.textPrimary,
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Checkbox(
                          value: isRead,
                          onChanged: (_) {
                            controller.toggleReadStatus(circularId);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            controller.toggleReadStatus(circularId);
                          },
                          child: AppText(
                            AppStrings.markAsRead,
                            style: AppTextStyle.bodyMedium,
                            fontSize: isTablet ? 16 : null,
                            color: isRead
                                ? Colors.green
                                : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
