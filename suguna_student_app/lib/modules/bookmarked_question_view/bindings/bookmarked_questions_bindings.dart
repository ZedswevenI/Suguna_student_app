import 'package:get/get.dart';
import 'package:suguna_student_app/modules/bookmarked_question_view/controllers/bookmarked_questions_controller.dart';
import 'package:suguna_student_app/modules/my_timetable/controllers/my_timetable_controller.dart';
import 'package:suguna_student_app/modules/student_activity/controllers/student_activity_controller.dart';

class BookmarkedQuestionsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookmarkedQuestionsController>(() => BookmarkedQuestionsController());
  }
}

