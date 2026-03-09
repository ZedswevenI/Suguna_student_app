import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../../../core/widgets/app_text.dart';
import '../../package_completion_report/views/pdf_viewer_page.dart';
import '../controllers/my_circulars_controller.dart';

class ViewCirculars extends GetView<MyCircularsController> {
  const ViewCirculars({super.key});

  @override
  Widget build(BuildContext context) {
    // Receive circular data passed via GoRouter extra
    final circular =
        GoRouterState.of(context).extra as Map<String, dynamic>? ?? {};

    final String subject = circular['subject'] ?? '';
    final String details = circular['description'] ?? '';
    final String date = _formatDate(circular['date']);
    final List<dynamic> files = circular['files'] ?? [];
    final String circularId = circular['id'] ?? '';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: 'Circular'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Date pill ──────────────────────────────────────────────
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: AppText(
                date,
                style: AppTextStyle.bodySmall,
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 14),

            // ── Subject ────────────────────────────────────────────────
            AppText(
              subject,
              style: AppTextStyle.titleMedium,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),

            const SizedBox(height: 14),
            const Divider(),
            const SizedBox(height: 14),

            // ── Details ────────────────────────────────────────────────
            AppText(
              details,
              style: AppTextStyle.bodyLarge,
              fontSize: 15,
              color: AppColors.textPrimary,
              // height: 1.6,
            ),

            // ── Attachments ────────────────────────────────────────────
            if (files.isNotEmpty) ...[
              const SizedBox(height: 24),
              AppText(
                'Attachments',
                style: AppTextStyle.titleSmall,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              const SizedBox(height: 12),
              ...files.asMap().entries.map((entry) {
                final int index = entry.key;
                final Map<String, dynamic> file =
                entry.value as Map<String, dynamic>;
                final String url = file['url'] ?? '';
                if (url.isEmpty) return const SizedBox.shrink();

                return _attachmentTile(
                  context,
                  label: 'Attachment ${index + 1}',
                  url: url,
                  title: subject,
                );
              }),
            ],

            const SizedBox(height: 24),

            // ── Mark as read ───────────────────────────────────────────
            if (circularId.isNotEmpty)
              Obx(() {
                final isRead = controller.isRead(circularId);
                return GestureDetector(
                  onTap: () => controller.toggleReadStatus(circularId),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: isRead
                          ? Colors.green.withOpacity(0.1)
                          : AppColors.primary.withOpacity(0.07),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isRead ? Colors.green : AppColors.primary,
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isRead
                              ? Icons.check_circle
                              : Icons.check_circle_outline,
                          color: isRead ? Colors.green : AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        AppText(
                          isRead ? 'Marked as Read' : 'Mark as Read',
                          style: AppTextStyle.bodyMedium,
                          fontWeight: FontWeight.w600,
                          color: isRead ? Colors.green : AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  // ── Attachment tile ────────────────────────────────────────────────────────
  Widget _attachmentTile(
      BuildContext context, {
        required String label,
        required String url,
        required String title,
      }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PdfViewerPage(filePath: url, title: title),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.red.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.picture_as_pdf,
                  color: Colors.red, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    label,
                    style: AppTextStyle.bodyMedium,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                  const SizedBox(height: 2),
                  AppText(
                    'Tap to view PDF',
                    style: AppTextStyle.bodySmall,
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────
  String _formatDate(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return '';
    try {
      final dt = DateTime.parse(isoDate);
      const weekdays = [
        'Monday', 'Tuesday', 'Wednesday', 'Thursday',
        'Friday', 'Saturday', 'Sunday'
      ];
      const months = [
        'January', 'February', 'March', 'April', 'May', 'June',
        'July', 'August', 'September', 'October', 'November', 'December'
      ];
      return '${weekdays[dt.weekday - 1]}, ${months[dt.month - 1]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return isoDate;
    }
  }
}