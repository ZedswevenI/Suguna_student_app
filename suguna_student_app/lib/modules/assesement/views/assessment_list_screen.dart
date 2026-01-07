
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/modules/assesement/views/quiz_item_container.dart';
import '../../../core/resources/app_strings.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_app_bar.dart';
import '../controllers/assesement_controller.dart';

class AssessmentListScreen extends GetView<AssessmentController> {
  const AssessmentListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppAppBar(title: AppStrings.myAssessments),
      body:  Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
          decoration: BoxDecoration(

              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20))),
          child: ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 8);
              },
              scrollDirection: Axis.vertical,
              itemCount: controller.quizzes.length,
              padding: const EdgeInsets.only(top: 16, bottom: 24),
              itemBuilder: (context, index) {
                return InkWell(
                    onTap: () {
                      context.push(AppRoutes.mainAssessmentPage);
                    },
                    child: QuizItemContainer(
                      dataObj: controller.quizzes[index],
                      quizCategoryName: "Main category",
                    ));
              }),
        ),
      ));
  }

}