
import 'package:get/get.dart';

import '../../../core/models/quiz_model.dart';
import '../../../core/models/quiz_questions_model.dart';


final sampleQuizResponse = AllQuizResponseModel(
  code: 200,
  status: true,
  count: 3,
  quizzes: [
    Quiz(
      id: "q1",
      title: "Algebra Basics",
      description: "Test your understanding of algebra fundamentals.",
      category: Category(
        id: "c1",
        title: "Mathematics",
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Quiz(
      id: "q2",
      title: "Newton’s Laws",
      description: "Quiz on motion and Newton’s laws of physics.",
      category: Category(
        id: "c2",
        title: "Physics",
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Quiz(
      id: "q3",
      title: "World Geography",
      description: "Countries, capitals, and physical geography.",
      category: Category(
        id: "c3",
        title: "Geography",
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ],
);


class AssessmentController extends GetxController {
  final isLoading = true.obs;
  final quizzes = <Quiz>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadQuizzes();
  }

  void loadQuizzes() async {
    quizzes.assignAll(sampleQuizResponse.quizzes ?? []);
    isLoading.value = false;
  }

  void onQuizTap(Quiz quiz) {
    Get.snackbar(
      "Quiz Selected",
      quiz.title ?? "",
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
