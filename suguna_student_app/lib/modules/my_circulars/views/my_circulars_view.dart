import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_rich_text.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_circulars/controllers/my_circulars_controller.dart';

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
          // Title Section
          _buildTitle(context, isTablet: false),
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
              // Title Section
              _buildTitle(context, isTablet: true),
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

  Widget _buildTitle(BuildContext context, {required bool isTablet}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: isTablet ? 32 : 16),
      child: AppRichText(
        textAlign: TextAlign.center,
        spans: [
          AppTextSpan(
            text: 'my',
            style: AppTextStyle.headlineMedium,
            color: AppColors.textPrimary,
          ),
          AppTextSpan(
            text: 'CIRCULAR',
            style: AppTextStyle.headlineMedium,
            color: AppColors.accent,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Date Header
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            vertical: isTablet ? 16 : 12,
            horizontal: isTablet ? 32 : 16,
          ),
          color: AppColors.primary,
          child: AppText(
            date,
            style: AppTextStyle.titleMedium,
            textAlign: TextAlign.center,
            color: AppColors.textWhite,
            fontSize: isTablet ? 20 : null,
          ),
        ),
        // Circular Entries
        Padding(
          padding: EdgeInsets.only(
            left: isTablet ? 48 : 24,
            right: isTablet ? 48 : 16,
          ),
          child: Column(
            children: [
              ...circulars.asMap().entries.map((entry) {
                final index = entry.key;
                final circular = entry.value;
                final isLast = index == circulars.length - 1;
                return _buildCircularEntry(
                  context,
                  circular,
                  showTimeline: !isLast,
                  isTablet: isTablet,
                );
              }),
            ],
          ),
        ),
        SizedBox(height: isTablet ? 24 : 16),
      ],
    );
  }

  Widget _buildCircularEntry(
    BuildContext context,
    Map<String, dynamic> circular, {
    required bool showTimeline,
    required bool isTablet,
  }) {
    final circularId = circular['id']?.toString() ?? '';
    if (circularId.isEmpty) return const SizedBox.shrink();

    return Obx(() {
      final isRead = controller.isRead(circularId);

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line
          SizedBox(
            width: 2,
            child: Column(
              children: [
                Container(width: 2, height: 40, color: Colors.grey[300]),
                if (showTimeline)
                  Container(width: 2, height: 60, color: Colors.grey[300]),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Circular content
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isTablet ? 28 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description
                  AppText(
                    circular['description']?.toString() ??
                        AppStrings.description,
                    style: AppTextStyle.bodyMedium,
                    color: AppColors.textPrimary,
                    fontSize: isTablet ? 18 : null,
                  ),
                  SizedBox(height: isTablet ? 16 : 12),
                  // Mark as Read checkbox
                  Row(
                    children: [
                      Checkbox(
                        value: isRead,
                        onChanged: (value) {
                          controller.toggleReadStatus(circularId);
                        },
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          controller.toggleReadStatus(circularId);
                        },
                        child: AppText(
                          AppStrings.markAsRead,
                          style: AppTextStyle.bodyMedium,
                          color: AppColors.textSecondary,
                          fontSize: isTablet ? 18 : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}
