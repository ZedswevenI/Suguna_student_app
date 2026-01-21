import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/theme/app_colors.dart';
import 'package:suguna_student_app/modules/bookmarked_question_view/controllers/bookmarked_questions_controller.dart';

// class QuestionDetailView extends StatefulWidget {
//   final String question;
//   final List<String> options;
//
//   const QuestionDetailView({
//     super.key,
//     required this.question,
//     required this.options,
//   });
//
//   @override
//   State<QuestionDetailView> createState() => _QuestionDetailViewState();
// }

class QuestionDetailView extends GetView<BookmarkedQuestionsController> {
  const QuestionDetailView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Question',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textWhite,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,
              color: AppColors.textWhite),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.textWhite,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              /// QUESTION
              Text(
                controller.question.text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),

              const SizedBox(height: 32),

              /// OPTIONS
              ...List.generate(
                controller.options.length,
                    (index) => _optionTile(
                  index,
                      controller.options[index].text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ============================
  /// OPTION TILE (Quiz-style)
  /// ============================
  Widget _optionTile(int index, String option) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {

        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.textWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color:  AppColors.primaryLight.withOpacity(0.2),
              width: 2,
            ),
          ),
          child: Text(
            option,
            style: TextStyle(
              fontSize: 14,
              fontWeight:
              FontWeight.normal,
              color: AppColors.black,
            ),
          ),
        ),
      ),
    );
  }
}
