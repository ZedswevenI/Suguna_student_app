import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/core/widgets/app_app_bar.dart';
import 'package:suguna_student_app/core/widgets/app_text.dart';
import 'package:suguna_student_app/modules/my_feedback/controllers/my_feedback_controller.dart';

class MyFeedbackView extends GetView<MyFeedbackController> {
  const MyFeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myFeedback),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppText(
                        AppStrings.submitFeedback,
                        style: AppTextStyle.titleLarge,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 16),
                      AppText(
                        AppStrings.rating,
                        style: AppTextStyle.labelLarge,
                      ),
                      Obx(
                        () => Row(
                          children: [
                            ...List.generate(5, (index) {
                              return IconButton(
                                icon: Icon(
                                  index < controller.rating.value
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: Colors.amber,
                                ),
                                onPressed: () {
                                  controller.rating.value = index + 1.0;
                                },
                              );
                            }),
                            const SizedBox(width: 8),
                            Text('${controller.rating.value}/5'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: controller.feedbackController,
                        decoration: InputDecoration(
                          labelText: AppStrings.yourFeedback,
                          border: const OutlineInputBorder(),
                        ),
                        maxLines: 5,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: controller.submitFeedback,
                        child: Text(AppStrings.submitFeedback),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AppText(
                AppStrings.myPreviousFeedback,
                style: AppTextStyle.titleLarge,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 8),
              if (controller.feedbackList.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: AppText(AppStrings.noFeedbackSubmitted),
                  ),
                )
              else
                ...controller.feedbackList.map(
                  (feedback) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const Icon(Icons.feedback),
                      title: AppText(
                        feedback['feedback'] ?? '',
                        style: AppTextStyle.bodyMedium,
                      ),
                      subtitle: AppText(
                        feedback['date'] ?? '',
                        style: AppTextStyle.bodySmall,
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...List.generate(5, (index) {
                            return Icon(
                              index < (feedback['rating'] as num).toInt()
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.amber,
                              size: 16,
                            );
                          }),
                        ],
                      ),
                      isThreeLine: true,
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
