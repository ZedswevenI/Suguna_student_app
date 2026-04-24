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
        if (controller.selectedStaff.value != null) {
          controller.selectedStaff.value = null;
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
              if (controller.selectedStaff.value != null) {
                controller.selectedStaff.value = null;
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
    // For now, we take the first active form. If multiple forms exist, we could add a selector.
    final currentForm = controller.activeForms.first;
    final staffPending = List<Map<String, dynamic>>.from(currentForm['staffPending'] ?? []);
    final hasStaff = staffPending.isNotEmpty;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isTablet ? 32 : 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(currentForm),
              const SizedBox(height: 24),
              if (hasStaff && controller.selectedStaff.value == null)
                _buildStaffSelection(staffPending, isTablet)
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
        AppText(
          form['title'] ?? 'Feedback Form',
          style: AppTextStyle.headlineSmall,
          fontWeight: FontWeight.bold,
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
    return Column(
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
            return InkWell(
              onTap: () => controller.selectStaff(staff),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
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
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.blue[50],
                      child: Icon(Icons.person, color: Colors.blue[400], size: 32),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      staff['staffName'] ?? 'Unknown Staff',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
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
                          color: Colors.grey[600],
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
    );
  }

  Widget _buildFeedbackForm(Map<String, dynamic> form, bool isTablet) {
    final staff = controller.selectedStaff.value;
    final questions = List<Map<String, dynamic>>.from(form['questions'] ?? []);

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
                      AppText(
                        "Giving feedback for:",
                        style: AppTextStyle.bodySmall,
                        color: Colors.blue[800],
                      ),
                      AppText(
                        staff['staffName'] ?? '',
                        style: AppTextStyle.bodyLarge,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => controller.selectedStaff.value = null,
                  child: const Text("Change"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
        ...questions.map((q) => _buildQuestionCard(q)).toList(),
        const SizedBox(height: 32),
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
                : const AppText(
                    "Submit Feedback",
                    style: AppTextStyle.titleMedium,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
          )),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> question) {
    final fieldId = question['fieldId'];
    final options = List<Map<String, dynamic>>.from(question['fieldOptions'] ?? []);

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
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
          const SizedBox(height: 20),
          Obx(() {
            final selectedValue = controller.answers[fieldId]?['fieldValue'];
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: options.map((option) {
                final isSelected = selectedValue == option['label'];
                return InkWell(
                  onTap: () => controller.setAnswer(fieldId, option['label']),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? AppColors.primary : Colors.grey[200]!,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isSelected) 
                          const Padding(
                            padding: EdgeInsets.only(right: 8),
                            child: Icon(Icons.check_circle, size: 18, color: AppColors.primary),
                          ),
                        Text(
                          option['label'],
                          style: TextStyle(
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
        ],
      ),
    );
  }
}
