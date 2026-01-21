

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';

import '../controllers/quiz_questions_controller.dart';

class QuizQuestionPage extends GetView<QuizQuestionController> {
  const QuizQuestionPage({super.key});
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // return true;
        return await showEndQuizAlertDialog(context,controller);
      },
      child: Scaffold(
          appBar: AppBar(
            leading: IconButton(

                onPressed: () {
                  showEndQuizAlertDialog(context,controller);
                },
                icon: const Icon(
                  Icons.close_rounded,
                  color: AppColors.textWhite,
                )),
            title: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  controller.quizName,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textWhite),
                ),
                SizedBox(
                  height: 4,
                ),
                Text(
                  controller.quizCategoryName,
                  style: TextStyle(fontSize: 12, color: AppColors.textWhite),
                ),
              ],
            ),
            backgroundColor: Colors.transparent,
            centerTitle: true,
            elevation: 0,
          ),
          backgroundColor: AppColors.primary,
          body: Obx(() => controller.isLoading.value
              ? const Center(
              child: CircularProgressIndicator(
                color: AppColors.textWhite,
              ))
              : Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppColors.textWhite,
                  borderRadius: BorderRadius.circular(20)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 32,
                  ),
                  Text(
                    "QUESTION ${controller.questionCount.value + 1} OF ${controller.allQuestions.length}",
                    style: TextStyle(
                        color: AppColors.warning,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Text(
                    "${controller.allQuestions[controller.questionCount.value].question}",
                    style: TextStyle(
                        color: AppColors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 44,
                  ),
                  optionContainerList(controller),
                  Spacer(),
                  SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () {
                          if(controller.questionCount.value == controller.allQuestions.length - 1) {
                            showEndQuizAlertDialog(context,controller,text: "Are you sure you want to complete the quiz");
                          } else {
                            controller.nextQuestion(
                                isSkipped: true);
                          }

                        },
                        style: TextButton.styleFrom(
                          textStyle: .new(
                              fontSize: 16, fontWeight: FontWeight.w500),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          backgroundColor: AppColors.primaryDark,
                        ),
                        child: Text(controller.questionCount.value == controller.allQuestions.length - 1 ? "Complete" : "Skip",
                            style: TextStyle(color: AppColors.textWhite)),
                      )),
                ],
              ),
            ),
          ))),
    );
  }

  Column optionContainerList(QuizQuestionController controller) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: controller
          .allQuestions[controller.questionCount.value].options
          .asMap()
          .entries
          .map((entry) =>
          optionContainer(entry.key, entry.value, controller))
          .toList(),
    );
  }

  Column optionContainer(int index, String optionName,
      QuizQuestionController controller) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            controller.nextQuestion(selectedOption: index);
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: (controller.optionSelectedIndex.value ==
                    index &&
                    controller.isAnswerCorrect.value == -1)
                    ? AppColors.primaryLight.withOpacity(0.4)
                    : (controller.optionSelectedIndex.value ==
                    index &&
                    controller.isAnswerCorrect.value == 1)
                    ? AppColors.success
                    : (controller.optionSelectedIndex.value ==
                    index &&
                    controller.isAnswerCorrect.value ==
                        0)
                    ? AppColors.textWhite
                    : AppColors.textWhite,
                border: Border.all(
                    color: (controller.optionSelectedIndex.value ==
                        index &&
                        controller.isAnswerCorrect.value == 0)
                        ? AppColors.error
                        : controller.optionSelectedIndex.value ==
                        index
                        ? Colors.transparent
                        : AppColors.primaryLight.withOpacity(0.1),
                    width: 2),
                borderRadius: BorderRadius.circular(20)),
            child: Text(
              optionName,
              style: TextStyle(
                  color: (controller.optionSelectedIndex.value ==
                      index &&
                      controller.isAnswerCorrect.value == 1)
                      ? AppColors.textWhite
                      : (controller.optionSelectedIndex.value ==
                      index &&
                      controller.isAnswerCorrect.value == 0)
                      ? AppColors.warning
                      : AppColors.black,
                  fontSize: 14,
                  fontWeight:
                  controller.optionSelectedIndex.value == index
                      ? FontWeight.bold
                      : FontWeight.normal),
            ),
          ),
        ),
        SizedBox(
          height: 12,
        ),
      ],
    );
  }

  Future<bool> showEndQuizAlertDialog(
      BuildContext context,
      QuizQuestionController controller,
  {
    String text  = "Are you sure you want to exit the current assessments?"
  }
      ) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.textWhite,
          titlePadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          title: Text(
            "Exit Assessments",
            style: TextStyle(fontSize: 18, color: AppColors.black),
          ),
          content: Text(
            text,
            style: TextStyle(fontSize: 16, color: AppColors.textPrimary),
          ),
          actions: [
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pop(false); // ❌ No
              },
              icon: Icon(
                Icons.close,
                size: 16,
                color: AppColors.textSecondary,
              ),
              label: Text(
                "No",
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.textWhite,
                side: BorderSide(
                  color: AppColors.primaryLight,
                  width: 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                context.pop();
                context.pop();
                controller.endQuiz();
              },
              icon: Icon(
                Icons.check,
                size: 16,
                color: AppColors.textWhite,
              ),
              label: Text(
                "Yes",
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                side: BorderSide(
                  color: AppColors.accent,
                  width: 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        );
      },
    );
    return result ?? false;
  }

}
