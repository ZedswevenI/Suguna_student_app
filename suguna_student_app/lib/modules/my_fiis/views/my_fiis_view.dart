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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // controller.loadFiisData();
    });
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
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

  // ─── Mobile Layout ───────────────────────────────────────────────────────────

  Widget _buildMobileLayout(BuildContext context) {
    if (controller.fiisData.isEmpty) {
      return Center(child: AppText(AppStrings.noFiisData));
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      itemCount: controller.fiisData.length,
      itemBuilder: (context, index) {
        final item = controller.fiisData[index];
        return _MaterialCard(
          item: item,
          onFileTap: (url) => controller.onFileClicked(url),
        );
      },
    );
  }

  // ─── Tablet Layout ────────────────────────────────────────────────────────────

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
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
          itemCount: controller.fiisData.length,
          itemBuilder: (context, index) {
            final item = controller.fiisData[index];
            return _MaterialCard(
              item: item,
              isTablet: true,
              onFileTap: (url) => controller.onFileClicked(url),
            );
          },
        ),
      ),
    );
  }
}

// ─── Material Card ─────────────────────────────────────────────────────────────

class _MaterialCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final bool isTablet;
  final void Function(String url) onFileTap;

  const _MaterialCard({
    required this.item,
    required this.onFileTap,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    final String title = item['title'] ?? '';
    final String description = item['description'] ?? '';
    final String status = item['status'] ?? '';
    final int classNo = item['classNo'] ?? 0;

    final String subjectName =
        item['subjectId']?['subjectName'] ?? '';

    final String topicName =
        item['topicId'] is Map ? '' : item['topicId'] ?? '';

    final String subTopicName =
    item['subTopicId'] is Map ? '' : item['subTopicId'] ?? '';
    final List attachments = item['attachmentUrl'] ?? [];
    final bool isActive = status.toLowerCase() == 'active';

    final availableFrom = item['availableFrom'] != null
        ? _formatDate(item['availableFrom'])
        : null;
    final availableUntil = item['availableUntil'] != null
        ? _formatDate(item['availableUntil'])
        : null;

    return Container(
      margin: EdgeInsets.only(bottom: isTablet ? 20 : 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Colored Top Accent Bar ──
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : Colors.grey.shade300,
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(14)),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(isTablet ? 20 : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header Row ──
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon box
                    Container(
                      width: isTablet ? 52 : 44,
                      height: isTablet ? 52 : 44,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.menu_book_rounded,
                        size: isTablet ? 26 : 22,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            title,
                            style: AppTextStyle.bodyMedium,
                            fontSize: isTablet ? 17 : 14,
                          ),
                          const SizedBox(height: 4),
                          AppText(
                            description,
                            style: AppTextStyle.bodySmall,
                            fontSize: isTablet ? 13 : 12,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _StatusBadge(
                      isActive: isActive,
                      label: status,
                      isTablet: isTablet,
                    ),
                  ],
                ),

                const SizedBox(height: 14),
                Divider(color: Colors.grey.shade100, height: 1),
                const SizedBox(height: 12),

                // ── Meta Badges ──
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (classNo > 0)
                      _MetaBadge(
                        icon: Icons.class_outlined,
                        label: 'Class $classNo',
                        isTablet: isTablet,
                      ),

                    if (subjectName.isNotEmpty)
                      _MetaBadge(
                        icon: Icons.book_outlined,
                        label: subjectName,
                        isTablet: isTablet,
                      ),

                    if (topicName.isNotEmpty)
                      _MetaBadge(
                        icon: Icons.topic_outlined,
                        label: topicName,
                        isTablet: isTablet,
                      ),

                    if (subTopicName.isNotEmpty)
                      _MetaBadge(
                        icon: Icons.subtitles_outlined,
                        label: subTopicName,
                        isTablet: isTablet,
                      ),

                    if (availableFrom != null)
                      _MetaBadge(
                        icon: Icons.calendar_today_outlined,
                        label: 'From $availableFrom',
                        isTablet: isTablet,
                      ),

                    if (availableUntil != null)
                      _MetaBadge(
                        icon: Icons.event_busy_outlined,
                        label: 'Until $availableUntil',
                        isTablet: isTablet,
                      ),
                  ],
                ),

                // ── Attachments ──
                if (attachments.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        Icons.attach_file_rounded,
                        size: isTablet ? 14 : 12,
                        color: Colors.grey.shade500,
                      ),
                      const SizedBox(width: 4),
                      AppText(
                        '${attachments.length} Attachment${attachments.length > 1 ? 's' : ''}',
                        style: AppTextStyle.bodySmall,
                        fontSize: isTablet ? 13 : 11,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...attachments.map((attachment) {
                    final String url = attachment['url'] ?? '';
                    final String fileName = url.split('/').last;
                    return _AttachmentTile(
                      fileName: fileName,
                      isTablet: isTablet,
                      onTap: () => onFileTap(url),
                    );
                  }),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic ms) {
    if (ms == null) return '';
    final dt = DateTime.fromMillisecondsSinceEpoch(ms as int);
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}

// ─── Status Badge ──────────────────────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final bool isActive;
  final String label;
  final bool isTablet;

  const _StatusBadge({
    required this.isActive,
    required this.label,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 12 : 10,
        vertical: isTablet ? 5 : 4,
      ),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFE6F4EA) : const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF34A853) : Colors.grey,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          AppText(
            label,
            style: AppTextStyle.bodySmall,
            fontSize: isTablet ? 12 : 10,
          ),
        ],
      ),
    );
  }
}

// ─── Meta Badge ────────────────────────────────────────────────────────────────

class _MetaBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isTablet;

  const _MetaBadge({
    required this.icon,
    required this.label,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 12 : 10,
        vertical: isTablet ? 6 : 5,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F6F9),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE0E4EA)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: isTablet ? 13 : 11, color: Colors.grey.shade600),
          const SizedBox(width: 5),
          AppText(
            label,
            style: AppTextStyle.bodySmall,
            fontSize: isTablet ? 12 : 11,
          ),
        ],
      ),
    );
  }
}

// ─── Attachment Tile ───────────────────────────────────────────────────────────

class _AttachmentTile extends StatelessWidget {
  final String fileName;
  final bool isTablet;
  final VoidCallback onTap;

  const _AttachmentTile({
    required this.fileName,
    required this.onTap,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 14 : 12,
          vertical: isTablet ? 12 : 10,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8F8),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFFFE0E0)),
        ),
        child: Row(
          children: [
            Container(
              width: isTablet ? 36 : 32,
              height: isTablet ? 36 : 32,
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.picture_as_pdf_rounded,
                color: Colors.redAccent,
                size: isTablet ? 20 : 17,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: AppText(
                fileName,
                style: AppTextStyle.bodySmall,
                fontSize: isTablet ? 13 : 12,
              ),
            ),
            Container(
              width: isTablet ? 32 : 28,
              height: isTablet ? 32 : 28,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.open_in_new_rounded,
                size: isTablet ? 16 : 14,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}