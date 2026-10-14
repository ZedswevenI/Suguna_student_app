import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/services/mdm_service.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/component/student_header.dart';
import 'package:suguna_student_app/modules/my_timetable/controllers/my_timetable_controller.dart';
import 'package:suguna_student_app/modules/my_timetable/views/zoom_meeting_page.dart';
import 'package:url_launcher/url_launcher.dart';

class MyTimetableView extends GetView<MyTimetableController> {
  const MyTimetableView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadTimetableData();
    });
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myTimetable),
      body: Obx(() {
        if (controller.isLoading.value) {
          return SizedBox(
              height: 200,
              child: const Center(child: CircularProgressIndicator()));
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
        children: [
          // Student Information Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            child: _buildStudentInfo(context, isTablet: false),
          ),
          // Date Selection Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: _buildDateButtons(context, isTablet: false),
          ),
          const SizedBox(height: 24),
        Obx(() {
          if (controller.isLoading.value && controller.timetableData.isEmpty) {
            return SizedBox(
                height: 200,
                child: const Center(child: CircularProgressIndicator()));
          }
          return controller.timetableData.isEmpty ? Padding(
            padding: const EdgeInsets.all(24),
            child: AppText(
              AppStrings.noTimetableForDate,
              style: AppTextStyle.bodyLarge,
              color: Colors.grey,
            ),
          ) : Column(
            children: [
              ...controller.timetableData.map(
                    (entry) => _buildTimetableEntry(
                  context,
                  batchCode: entry['batchCode'] ?? '',
                  venue: entry['venue'] ?? '',
                  description: entry['description'] ?? '',
                  timing: entry['timing'] ?? '',
                  faculty: entry['faculty'] ?? '',
                  meetingMode: entry['meetingMode'] ?? '',
                  zoomUrl: entry['zoomUrl'] ?? '',
                  isTablet: false,
                ),
              )
            ],
          );
        }),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // Tablet/iPad Layout - Centered with larger spacing
  Widget _buildTabletLayout(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1200),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Student Information Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 32,
                horizontal: 48,
              ),
              child: _buildStudentInfo(context, isTablet: true),
            ),
            // Date Selection Buttons
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 64,
                vertical: 16,
              ),
              child: _buildDateButtons(context, isTablet: true),
            ),
            const SizedBox(height: 32),
            Obx(() {
              // if (controller.isLoading.value && controller.timetableData.isEmpty) {
              //   return SizedBox(
              //       height: 200,
              //       child: const Center(child: CircularProgressIndicator()));
              // }
             return  controller.timetableData.isEmpty ? Padding(
              padding: const EdgeInsets.all(48),
              child: AppText(
                AppStrings.noTimetableForDate,
                style: AppTextStyle.bodyLarge,
                color: Colors.grey,
                fontSize: 20,
              ),
              ) : Column(
               children: [
                 ...controller.timetableData.map(
                       (entry) => _buildTimetableEntry(
                     context,
                     batchCode: entry['batchCode'] ?? '',
                     venue: entry['venue'] ?? '',
                     description: entry['description'] ?? '',
                     timing: entry['timing'] ?? '',
                     faculty: entry['staffCode'] ?? '',
                     meetingMode: entry['meetingMode'] ?? '',
                     zoomUrl: entry['zoomUrl'] ?? '',
                     isTablet: true,
                   ),
                 )
               ],
             );
            }),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentInfo(BuildContext context, {required bool isTablet}) {
    return StudentHeader(isTablet: isTablet);
  }

  Widget _buildDateButtons(BuildContext context, {required bool isTablet}) {
   return SizedBox(
      height: isTablet ? 90 : 72,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.availableDates.length,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemBuilder: (context, index) {
          final date = controller.availableDates[index];
          final isSelected = controller.selectedDateIndex.value == index;
          final DateTime dateTime = date['date'];

          return Padding(
            padding: EdgeInsets.only(right: isTablet ? 16 : 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => controller.selectDate(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: isTablet ? 120 : 100,
                decoration: BoxDecoration(
                  color: isSelected
                      ? (index == 0
                      ? AppColors.success
                      : AppColors.info)
                      : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ]
                      : [],
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      "${_getWeekDay(dateTime)} ${dateTime.day}",
                      style: AppTextStyle.bodySmall,
                      color: isSelected ? Colors.white70 : Colors.black54,
                    ),
                    const SizedBox(height: 4),
                    AppText(
                      date['label'] ?? '', // 12 Jan=
                      style: isTablet
                          ? AppTextStyle.titleMedium
                          : AppTextStyle.titleSmall,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _getWeekDay(DateTime date) {
    const weekDays = [
      'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
    ];
    return weekDays[date.weekday - 1];
  }

  Widget _buildTimetableEntry(
    BuildContext context, {
    required String batchCode,
    required String venue,
    required String description,
    required String timing,
    required String faculty,
    required String meetingMode,
    required String zoomUrl,
    required bool isTablet,
  }) {
    final isOnline = meetingMode.toUpperCase() == 'ONLINE';
    final hasZoomUrl = zoomUrl.isNotEmpty;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isTablet ? 64 : 24,
        vertical: isTablet ? 12 : 8,
      ),
      padding: EdgeInsets.all(isTablet ? 24 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoRow(context, label: AppStrings.batchCode, value: batchCode),
          const SizedBox(height: 12),
          _buildInfoRow(context, label: AppStrings.venue, value: venue),
          if (description.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildInfoRow(
              context,
              label: AppStrings.description,
              value: description,
            ),
          ],
          const SizedBox(height: 12),
          _buildInfoRow(
            context,
            label: AppStrings.timing,
            value: timing,
            isHighlighted: true,
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            context,
            label: AppStrings.faculty,
            value: faculty,
            isHighlighted: true,
          ),
          const SizedBox(height: 12),
          _buildModeRow(context, meetingMode, isTablet),
          if (isOnline && hasZoomUrl) ...[
            const SizedBox(height: 12),
            _buildZoomRow(context, zoomUrl, isTablet),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required String label,
    required String value,
    bool isHighlighted = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: ResponsiveHelper.isTablet(context) ? 140 : 100,
          child: Text(
            label,
            style: TextStyle(
              fontSize: ResponsiveHelper.isTablet(context) ? 16 : 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ),
        Expanded(
          child: AppText(
            value.isEmpty ? '-' : value,
            style: AppTextStyle.bodyMedium,
            color: isHighlighted ? AppColors.error : Colors.black87,
            fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildModeRow(BuildContext context, String mode, bool isTablet) {
    final isOnline = mode.toUpperCase() == 'ONLINE';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: isTablet ? 140 : 100,
          child: Text(
            "Mode",
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: isOnline
                ? Colors.green.withValues(alpha: 0.1)
                : Colors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isOnline ? Colors.green : Colors.blue,
              width: 0.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isOnline ? Icons.videocam_outlined : Icons.location_on_outlined,
                size: 14,
                color: isOnline ? Colors.green : Colors.blue,
              ),
              const SizedBox(width: 4),
              Text(
                mode.toUpperCase(),
                style: TextStyle(
                  fontSize: isTablet ? 14 : 12,
                  fontWeight: FontWeight.w600,
                  color: isOnline ? Colors.green : Colors.blue,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildZoomRow(BuildContext context, String zoomUrl, bool isTablet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: isTablet ? 140 : 100,
          child: Text(
            "Zoom Link",
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () async {
              // Only school-managed (MDM) devices get the locked-down
              // in-app browser; on personal/unmanaged devices, just hand
              // off to the Zoom app or the device's own browser as usual.
              final isManaged = await MdmService.isManaged();
              if (!isManaged) {
                final uri = Uri.parse(zoomUrl);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
                return;
              }

              if (!context.mounted) return;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ZoomMeetingPage(zoomUrl: zoomUrl),
                ),
              );
            },
            child: Row(
              children: [
                const Icon(Icons.videocam, size: 16, color: Colors.blue),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    "Join Meeting",
                    style: TextStyle(
                      fontSize: isTablet ? 16 : 14,
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
