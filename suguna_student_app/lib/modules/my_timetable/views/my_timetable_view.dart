import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/modules/my_timetable/controllers/my_timetable_controller.dart';

class MyTimetableView extends GetView<MyTimetableController> {
  const MyTimetableView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Timetable'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textWhite,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.home),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.timetableData.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              // Student Information Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth > 600;
                    if (isWide) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Circular Icon
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey[200],
                              border: Border.all(
                                color: AppColors.accentLight,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.school,
                              size: 35,
                              color: AppColors.accent,
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Student Name
                          Text(
                            controller.studentName.value,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 32),
                          // Enrolment No.
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Enrolment No.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                controller.enrolmentNo.value,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 32),
                          // Batch Code
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Batch Code',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                controller.batchCode.value,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    } else {
                      // Mobile layout - stacked
                      return Column(
                        children: [
                          // Circular Icon
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey[200],
                              border: Border.all(
                                color: AppColors.accentLight,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.school,
                              size: 35,
                              color: AppColors.accent,
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Student Name
                          Text(
                            controller.studentName.value,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Enrolment No. and Batch Code in row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Enrolment No.
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Enrolment No.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    controller.enrolmentNo.value,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 24),
                              // Batch Code
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Batch Code',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    controller.batchCode.value,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
              // Title Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'myTIMETABLE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                ),
              ),
              // Date Selection Buttons
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    ...controller.availableDates.asMap().entries.map((entry) {
                      final index = entry.key;
                      final date = entry.value;
                      final isSelected =
                          controller.selectedDateIndex.value == index;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: index < controller.availableDates.length - 1
                                ? 12
                                : 0,
                          ),
                          child: ElevatedButton(
                            onPressed: () => controller.selectDate(index),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isSelected
                                  ? (index == 0
                                        ? AppColors.success
                                        : AppColors.info)
                                  : Colors.grey[300],
                              foregroundColor: isSelected
                                  ? Colors.white
                                  : Colors.black87,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              date['label'] ?? '',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Timetable Entries
              if (controller.timetableData.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No timetable entries for selected date',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              else
                ...controller.timetableData.map(
                  (entry) => _buildTimetableEntry(
                    context,
                    batchCode: entry['batchCode'] ?? '',
                    venue: entry['venue'] ?? '',
                    description: entry['description'] ?? '',
                    timing: entry['timing'] ?? '',
                    faculty: entry['faculty'] ?? '',
                  ),
                ),
              const SizedBox(height: 24),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildTimetableEntry(
    BuildContext context, {
    required String batchCode,
    required String venue,
    required String description,
    required String timing,
    required String faculty,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(16),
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
          _buildInfoRow(context, label: 'Batch Code', value: batchCode),
          const SizedBox(height: 12),
          _buildInfoRow(context, label: 'Venue', value: venue),
          if (description.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildInfoRow(context, label: 'Description', value: description),
          ],
          const SizedBox(height: 12),
          _buildInfoRow(
            context,
            label: 'Timing',
            value: timing,
            isHighlighted: true,
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            context,
            label: 'Faculty',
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
          width: 100,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ),
        Expanded(
          child: Text(
            value.isEmpty ? '-' : value,
            style: TextStyle(
              fontSize: 14,
              color: isHighlighted ? AppColors.error : Colors.black87,
              fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
