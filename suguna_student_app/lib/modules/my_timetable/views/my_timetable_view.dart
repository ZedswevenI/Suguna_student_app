import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/component/student_header.dart';
import 'package:suguna_student_app/modules/my_timetable/controllers/my_timetable_controller.dart';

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
    return Center(
      child: ConstrainedBox(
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
    required bool isTablet,
  }) {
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
            color: Colors.grey.withOpacity(0.1),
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
}
