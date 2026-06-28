import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/utils/responsive_helper.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_feedback/controllers/my_feedback_controller.dart';

class MyFeedbackView extends GetView<MyFeedbackController> {
  const MyFeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);

    return Obx(() => WillPopScope(
      onWillPop: () async {
        if (controller.isSelectingStaff.value) {
          controller.isSelectingStaff.value = false;
          return false;
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FD),
        appBar: AppAppBar(
          title: AppStrings.myFeedback,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (controller.isSelectingStaff.value) {
                controller.isSelectingStaff.value = false;
              } else {
                context.pop();
              }
            },
          ),
        ),
        body: controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : controller.activeForms.isEmpty
            ? _buildEmptyState()
            : _buildMainContent(isTablet),
      ),
    ));
  }


  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.feedback_outlined, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          AppText(
            "No active feedback forms at the moment.",
            style: AppTextStyle.titleMedium,
            color: Colors.grey[600],
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: controller.loadActiveFeedback,
            child: const Text("Refresh"),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(bool isTablet) {
    final currentForm = controller.activeForms.first;
    final hasStaff = controller.allStaff.isNotEmpty;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isTablet ? 16 : 8),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(currentForm),
              const SizedBox(height: 24),
              if (hasStaff && controller.isSelectingStaff.value)
                _buildStaffSelection(controller.allStaff, isTablet)
              else if (!hasStaff || controller.selectedStaff.value != null)
                _buildFeedbackForm(currentForm, isTablet),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(Map<String, dynamic> form) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppText(
                form['title'] ?? 'Feedback Form',
                style: AppTextStyle.headlineSmall,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (controller.profileData['batchCode'] != null) ...[
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary.withOpacity(0.2)),
                ),
                child: AppText(
                  controller.profileData['batchCode'],
                  style: AppTextStyle.labelLarge,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
        if (form['description'] != null) ...[
          const SizedBox(height: 8),
          AppText(
            form['description'],
            style: AppTextStyle.bodyMedium,
            color: Colors.grey[600],
          ),
        ],
      ],
    );
  }

  Widget _buildStaffSelection(List<Map<String, dynamic>> staffList, bool isTablet) {
    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppText(
          "Select a staff member to give feedback:",
          style: AppTextStyle.titleMedium,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isTablet ? 3 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemCount: staffList.length,
          itemBuilder: (context, index) {
            final staff = staffList[index];
            final staffId = staff['staffId'] as String?;
            final isSubmitted = staffId != null &&
                controller.submittedStaffIds.contains(staffId);

            return InkWell(
              onTap: () => controller.selectStaff(staff),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSubmitted ? Colors.green[50] : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: isSubmitted
                      ? Border.all(color: Colors.green[300]!, width: 1.5)
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor:
                              isSubmitted ? Colors.green[100] : Colors.blue[50],
                          child: Icon(
                            Icons.person,
                            color: isSubmitted
                                ? Colors.green[600]
                                : Colors.blue[400],
                            size: 32,
                          ),
                        ),
                        if (isSubmitted)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check,
                                  size: 12, color: Colors.white),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      staff['staffName'] ?? 'Unknown Staff',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: isSubmitted ? Colors.green[700] : Colors.black,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (staff['subjectName'] != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        staff['subjectName'],
                        style: TextStyle(
                          fontSize: 11,
                          color:
                              isSubmitted ? Colors.green[500] : Colors.grey[600],
                        ),
                      ),
                    ],
                    if (isSubmitted) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Submitted',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.green[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ],
    ));
  }

  Widget _buildFeedbackForm(Map<String, dynamic> form, bool isTablet) {
    final staff = controller.selectedStaff.value;
    final questions = List<Map<String, dynamic>>.from(form['questions'] ?? []);
    final groupedQuestions = _groupQuestionsByPart(questions);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (staff != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue[100]!),
            ),
            child: Row(
              children: [
                const Icon(Icons.person, color: Colors.blue),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppText(
                            staff['staffName'] ?? '',
                            style: AppTextStyle.bodyLarge,
                            fontWeight: FontWeight.bold,
                          ),
                          if (staff['subjectName'] != null) ...[
                             const AppText(" | ", style: AppTextStyle.bodyMedium),
                             AppText(
                              staff['subjectName'],
                              style: AppTextStyle.bodyMedium,
                              color: AppColors.textSecondary,
                            ),
                          ],
                        ],
                      ),
                      if (form['phase'] != null)
                        AppText(
                          "Phase ${form['phase']}",
                          style: AppTextStyle.bodySmall,
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => controller.isSelectingStaff.value = true,
                  child: const Text("Change"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],

        ...groupedQuestions.entries.map((entry) {
          final partName = entry.key;
          final partQuestions = entry.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (partName.isNotEmpty && partName != 'General') ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: 16, top: 8),
                  child: AppText(
                    "Part $partName",
                    style: AppTextStyle.titleMedium,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
              ...partQuestions.map((q) => _buildQuestionCard(q)).toList(),
              const SizedBox(height: 16),
            ],
          );
        }).toList(),

        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppText(
                'Remarks',
                style: AppTextStyle.titleSmall,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              const SizedBox(height: 12),
              TextField(
                onChanged: (value) => controller.remarks.value = value,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Enter your remarks (optional)...',
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                  filled: true,
                  fillColor: Colors.grey[50],
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[200]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[200]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: AppColors.primary, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: Obx(() => ElevatedButton(
            onPressed: controller.isSubmitting.value
                ? null
                : () => controller.submitFeedback(form['_id']),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              shadowColor: AppColors.primary.withOpacity(0.4),
            ),
            child: controller.isSubmitting.value
                ? const CircularProgressIndicator(color: Colors.white)
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        controller.isLastPendingStaff ? "Submit" : "Submit & Next",
                        style: AppTextStyle.titleMedium,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      if (!controller.isLastPendingStaff) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                      ],
                    ],
                  ),
          )),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Map<String, List<Map<String, dynamic>>> _groupQuestionsByPart(List<Map<String, dynamic>> questions) {
    Map<String, List<Map<String, dynamic>>> grouped = {};
    for (var q in questions) {
      String part = q['part'] ?? 'General';
      if (!grouped.containsKey(part)) {
        grouped[part] = [];
      }
      grouped[part]!.add(q);
    }
    return grouped;
  }

  Widget _buildQuestionCard(Map<String, dynamic> question) {
    final fieldId = question['fieldId'];
    final fieldType = question['fieldType'] ?? 'radio';
    final options = List<Map<String, dynamic>>.from(question['fieldOptions'] ?? []);

    if (fieldType == 'text') {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              question['fieldText'] ?? '',
              style: AppTextStyle.titleSmall,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
            const SizedBox(height: 12),
            TextField(
              onChanged: (value) => controller.setAnswer(fieldId, value),
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Enter your feedback...',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                filled: true,
                fillColor: Colors.grey[50],
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[200]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: AppText(
              question['fieldText'] ?? '',
              style: AppTextStyle.titleSmall,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 3,
            child: Obx(() {
              final selectedValue = controller.answers[fieldId]?['fieldValue'];
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.end,
                children: options.map((option) {
                  final isSelected = selectedValue == option['label'];
                  return InkWell(
                    onTap: () => controller.setAnswer(fieldId, option['label']),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.grey[50],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : Colors.grey[200]!,
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isSelected)
                            const Padding(
                              padding: EdgeInsets.only(right: 6),
                              child: Icon(Icons.check_circle, size: 14, color: AppColors.primary),
                            ),
                          Text(
                            option['label'],
                            style: TextStyle(
                              fontSize: 12,
                              color: isSelected ? AppColors.primary : Colors.grey[700],
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            }),
          ),
        ],
      ),
    );
  }
}
