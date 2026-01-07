import 'package:get/get.dart';
import 'package:suguna_student_app/modules/my_attendance/controllers/my_attendance_controller.dart';

import '../controllers/assesement_controller.dart';
import '../controllers/quiz_questions_controller.dart';

class AssessmentBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssessmentController>(() => AssessmentController());
    Get.lazyPut<QuizQuestionController>(() => QuizQuestionController(),fenix: true);

  }
}

