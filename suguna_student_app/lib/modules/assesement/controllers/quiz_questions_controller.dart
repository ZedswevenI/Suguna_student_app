import 'package:get/get.dart';

import '../../../core/models/quiz_model.dart';
import '../../../core/models/quiz_questions_model.dart';

final sampleQuizQuestionResponse = QuizQuestionResponseModel(
  code: 200,
  status: true,
  quiz: Quiz(
    id: "quiz_001",
    title: "Algebra Basics",
    description: "Test your understanding of algebra fundamentals",
    category: Category(
      id: "cat_001",
      title: "Mathematics",
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  ),
  questions: [
    Question(
      id: "q_001",
      question: "What is the value of x in the equation 2x + 4 = 10?",
      options: [
        "2",
        "3",
        "4",
        "5",
      ],
      correctOptionIndex: 1,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Question(
      id: "q_002",
      question: "Which of the following is a linear equation?",
      options: [
        "x² + 2x + 1 = 0",
        "2x + 3 = 7",
        "x³ − 4 = 0",
        "xy = 10",
      ],
      correctOptionIndex: 1,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Question(
      id: "q_003",
      question: "If x = 5, what is the value of 3x − 2?",
      options: [
        "10",
        "11",
        "13",
        "15",
      ],
      correctOptionIndex: 2,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ],
);


class QuizQuestionController extends GetxController {

  final arguments = Get.arguments;

  var allQuestions = <Question>[];

  var isLoading = false.obs;
  var questionCount = 0.obs;
  var optionSelectedIndex = (-1).obs;
  var isAnswerCorrect = (-1).obs;

  var quizId = "";
  var quizName = "";
  var quizCategoryName = "";
  var skipQuestionCount = 0;
  var correctAnswerCount = 0;
  var incorrectAnswerCount = 0;

  bool _isProcessing = false;


  @override
  void onInit() {
    quizId = sampleQuizQuestionResponse.quiz?.id ?? "";
    quizName = sampleQuizQuestionResponse.quiz?.title ?? "";
    quizCategoryName =  sampleQuizQuestionResponse.quiz?.category?.title ?? "";
    getAllQuizList();
    super.onInit();
  }

  void getAllQuizList() async {
    isLoading.value = true;
    await Future.delayed(Duration(seconds: 1));
    isLoading.value = false;
    allQuestions.addAll(sampleQuizQuestionResponse.questions ?? List.empty());
  }

  // void nextQuestion({bool isSkipped = false, int selectedOption = -1}) async {
  //   isAnswerCorrect.value = -1;
  //   optionSelectedIndex.value = selectedOption;
  //   if (isSkipped) {
  //     isAnswerCorrect.value = -1;
  //     optionSelectedIndex.value = -1;
  //     skipQuestionCount++;
  //   } else {
  //     await Future.delayed(Duration(seconds: 1));
  //     if (allQuestions[questionCount.value].correctOptionIndex ==
  //         selectedOption) {
  //       isAnswerCorrect.value = 1;
  //       await Future.delayed(Duration(seconds: 1));
  //       correctAnswerCount++;
  //     } else {
  //       isAnswerCorrect.value = 0;
  //       await Future.delayed(Duration(seconds: 1));
  //       incorrectAnswerCount++;
  //     }
  //   }
  //   if (questionCount.value == allQuestions.length - 1) {
  //     endQuiz();
  //   } else {
  //     isAnswerCorrect.value = -1;
  //     optionSelectedIndex.value = -1;
  //     questionCount.value += 1;
  //   }
  // }

  Future<void> nextQuestion({
    bool isSkipped = false,
    int selectedOption = -1,
  }) async {
    if (_isProcessing) return; // ✅ prevent double taps
    _isProcessing = true;

    // ----------------------------
    // SKIP QUESTION
    // ----------------------------
    if (isSkipped) {
      skipQuestionCount++;
      _moveToNextQuestion();
      _isProcessing = false;
      return;
    }

    // ----------------------------
    // ANSWER SELECTED
    // ----------------------------
    optionSelectedIndex.value = selectedOption;

    final correctIndex =
        allQuestions[questionCount.value].correctOptionIndex;

    if (selectedOption == correctIndex) {
      isAnswerCorrect.value = 1;
      correctAnswerCount++;
    } else {
      isAnswerCorrect.value = 0;
      incorrectAnswerCount++;
    }

    // show correct / wrong state for UI
    await Future.delayed(const Duration(seconds: 1));

    // ----------------------------
    // MOVE NEXT OR END QUIZ
    // ----------------------------
    _moveToNextQuestion();

    _isProcessing = false;
  }

  void _moveToNextQuestion() {
    if (questionCount.value >= allQuestions.length - 1) {
      endQuiz();
    } else {
      questionCount.value++;

      // reset UI state
      isAnswerCorrect.value = -1;
      optionSelectedIndex.value = -1;
    }
  }



  void endQuiz() {
    // Get.offAndToNamed(AppRoutes.quizResultPage, arguments: {
    //   ARG_QUIZ_NAME: quizName,
    //   ARG_QUIZ_CATEGORY_NAME: quizCategoryName,
    //   ARG_SKIPPED_QUESTIONS_COUNT: skipQuestionCount,
    //   ARG_CORRECT_ANSWER_COUNT: correctAnswerCount,
    //   ARG_INCORRECT_ANSWER_COUNT: incorrectAnswerCount
    // });
  }
}
