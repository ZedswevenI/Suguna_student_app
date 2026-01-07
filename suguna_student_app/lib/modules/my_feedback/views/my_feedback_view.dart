import 'package:flutter/material.dart';
import 'package:get/get.dart';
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

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myFeedback),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(isTablet ? 32 : 16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _submitFeedbackCard(isTablet),
                  const SizedBox(height: 32),
                  _previousFeedbackSection(isTablet),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // ---------------------------------------------------------------------------
  // SUBMIT FEEDBACK CARD
  // ---------------------------------------------------------------------------
  Widget _submitFeedbackCard(bool isTablet) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(isTablet ? 28 : 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              AppStrings.submitFeedback,
              style: AppTextStyle.titleLarge,
              fontWeight: FontWeight.bold,
              fontSize: isTablet ? 26 : null,
            ),

            const SizedBox(height: 20),

            AppText(
              AppStrings.rating,
              style: AppTextStyle.labelLarge,
            ),

            const SizedBox(height: 8),

            Obx(() => _ratingRow(isTablet)),

            const SizedBox(height: 20),

            TextField(
              controller: controller.feedbackController,
              maxLines: isTablet ? 6 : 4,
              decoration: InputDecoration(
                hintText: AppStrings.yourFeedback,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.submitFeedback,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: EdgeInsets.symmetric(
                    vertical: isTablet ? 18 : 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: AppText(
                  AppStrings.submitFeedback,
                  style: AppTextStyle.titleMedium,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: isTablet ? 18 : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // RATING ROW
  // ---------------------------------------------------------------------------
  Widget _ratingRow(bool isTablet) {
    return Row(
      children: [
        ...List.generate(5, (index) {
          return IconButton(
            icon: Icon(
              index < controller.rating.value
                  ? Icons.star_rounded
                  : Icons.star_outline_rounded,
              color: Colors.amber,
              size: isTablet ? 36 : 28,
            ),
            onPressed: () {
              controller.rating.value = index + 1.0;
            },
          );
        }),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.amber.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: AppText(
            '${controller.rating.value}/5',
            style: AppTextStyle.bodyMedium,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // PREVIOUS FEEDBACK
  // ---------------------------------------------------------------------------
  Widget _previousFeedbackSection(bool isTablet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          AppStrings.myPreviousFeedback,
          style: AppTextStyle.titleLarge,
          fontWeight: FontWeight.bold,
          fontSize: isTablet ? 26 : null,
        ),

        const SizedBox(height: 16),

        if (controller.feedbackList.isEmpty)
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: EdgeInsets.all(isTablet ? 24 : 16),
              child: AppText(
                AppStrings.noFeedbackSubmitted,
                style: AppTextStyle.bodyMedium,
                fontSize: isTablet ? 18 : null,
              ),
            ),
          )
        else
          ...controller.feedbackList.map(
                (feedback) => _feedbackItem(feedback, isTablet),
          ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // FEEDBACK ITEM
  // ---------------------------------------------------------------------------
  Widget _feedbackItem(Map<String, dynamic> feedback, bool isTablet) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: EdgeInsets.all(isTablet ? 20 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.feedback_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: AppText(
                    feedback['feedback'] ?? '',
                    style: AppTextStyle.bodyMedium,
                    fontSize: isTablet ? 18 : null,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  feedback['date'] ?? '',
                  style: AppTextStyle.bodySmall,
                  color: AppColors.textSecondary,
                ),
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      index < (feedback['rating'] as num).toInt()
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                      size: isTablet ? 20 : 16,
                    );
                  }),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
