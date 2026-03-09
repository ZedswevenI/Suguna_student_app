import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_circulars/controllers/my_circulars_controller.dart';

import '../../../core/routes/app_routes.dart';

class MyCircularsView extends GetView<MyCircularsController> {
  const MyCircularsView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadCirculars();
    });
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

  // ── Mobile Layout ──────────────────────────────────────────────────────────
  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
            ...controller.circularsByDate.entries.map((entry) {
              return _buildDateGroup(context, entry.key, entry.value,
                  isTablet: false);
            }),
        ],
      ),
    );
  }

  // ── Tablet Layout ──────────────────────────────────────────────────────────
  Widget _buildTabletLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                ...controller.circularsByDate.entries.map((entry) {
                  return _buildDateGroup(context, entry.key, entry.value,
                      isTablet: true);
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatarIcon({required double size, required double iconSize}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.backgroundLight,
        border: Border.all(color: AppColors.accentLight, width: 2),
      ),
      child: Icon(Icons.school, size: iconSize, color: AppColors.accent),
    );
  }

  Widget _headerInfo(
      String label, String value, bool alignEnd, bool isTablet) {
    return Obx(() => Column(
      crossAxisAlignment:
      alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        AppText(
          label,
          style: AppTextStyle.labelMedium,
          color: AppColors.textSecondary,
          fontSize: isTablet ? 16 : 12,
        ),
        const SizedBox(height: 4),
        AppText(
          value,
          style: AppTextStyle.bodyMedium,
          fontWeight: FontWeight.w500,
          fontSize: isTablet ? 18 : 14,
        ),
      ],
    ));
  }

  // ── Date group ─────────────────────────────────────────────────────────────
  Widget _buildDateGroup(
      BuildContext context,
      String date,
      List<Map<String, dynamic>> circulars, {
        required bool isTablet,
      }) {
    return Padding(
      padding: EdgeInsets.only(
          top: isTablet ? 24 : 16, bottom: isTablet ? 16 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date pill
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isTablet ? 32 : 16),
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: isTablet ? 10 : 8,
                  horizontal: isTablet ? 20 : 16),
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
                left: isTablet ? 40 : 20, right: isTablet ? 40 : 16),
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

  // ── Circular entry card ────────────────────────────────────────────────────
  Widget _buildCircularEntry(
      BuildContext context,
      Map<String, dynamic> circular, {
        required bool isLast,
        required bool isTablet,
      }) {
    final circularId = circular['id']?.toString() ?? '';
    if (circularId.isEmpty) return const SizedBox.shrink();

    final hasFiles = (circular['files'] as List?)?.isNotEmpty ?? false;

    return Obx(() {
      final isRead = controller.isRead(circularId);
      return InkWell(
        onTap: () {
          // Pass the full circular map as extra
          context.push(AppRoutes.viewCirculars, extra: circular);
        },
        borderRadius: BorderRadius.circular(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Timeline dot + line ──────────────────────────────────
            Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isRead ? Colors.green : AppColors.primary,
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

            // ── Card ─────────────────────────────────────────────────
            Expanded(
              child: Container(
                margin: EdgeInsets.only(bottom: isTablet ? 24 : 16),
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
                    // Subject
                    AppText(
                      circular['subject'] ?? '',
                      style: AppTextStyle.bodyMedium,
                      fontWeight: FontWeight.w600,
                      fontSize: isTablet ? 17 : 14,
                      color: AppColors.textPrimary,
                    ),
                    const SizedBox(height: 6),
                    // Details preview
                    AppText(
                      circular['description'] ?? '',
                      style: AppTextStyle.bodySmall,
                      fontSize: isTablet ? 15 : 13,
                      color: AppColors.textSecondary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        // PDF badge
                        if (hasFiles)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.picture_as_pdf,
                                    size: 14, color: Colors.red),
                                const SizedBox(width: 4),
                                AppText(
                                  'PDF',
                                  style: AppTextStyle.bodySmall,
                                  color: Colors.red,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                          ),
                        const Spacer(),
                        // Mark as read
                        GestureDetector(
                          onTap: () => controller.toggleReadStatus(circularId),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 20,
                                height: 20,
                                child: Checkbox(
                                  value: isRead,
                                  onChanged: (_) =>
                                      controller.toggleReadStatus(circularId),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4)),
                                  materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                                ),
                              ),
                              const SizedBox(width: 6),
                              AppText(
                                AppStrings.markAsRead,
                                style: AppTextStyle.bodySmall,
                                fontSize: isTablet ? 14 : 12,
                                color: isRead
                                    ? Colors.green
                                    : AppColors.textSecondary,
                              ),
                            ],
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