
import 'package:flutter/material.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';

import '../../../core/models/quiz_model.dart';

class QuizItemContainer extends StatelessWidget {
  final Quiz? dataObj;
  final String? quizCategoryName;

  const QuizItemContainer(
      {super.key, required this.dataObj, this.quizCategoryName = ""});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.textHint),
          borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${dataObj?.title}",
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.error)),
                  SizedBox(
                    height: 4,
                  ),
                  Text(
                      quizCategoryName?.isEmpty == true
                          ? "${dataObj?.category?.title} - 10 Questions"
                          : "$quizCategoryName - 10 Questions",
                      style: TextStyle(fontSize: 12, color: AppColors.textPrimary))
                ],
              )
            ],
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppColors.primary,
            size: 16,
          )
        ],
      ),
    );
  }
}
