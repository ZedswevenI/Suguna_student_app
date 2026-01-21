import 'package:get/get.dart';

class StudentActivityController extends GetxController {
  var isLoading = false.obs;

  /// Grouped by date
  var activityByDate = <String, List<Map<String, dynamic>>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadActivities();
  }

  Future<void> loadActivities() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    activityByDate.value = {
      'Friday, January 2, 2026': [
        {
          'title': 'Assignment Submitted',
          'description': 'Math Assignment – Chapter 5',
          'time': '10:30 AM',
          'type': 'assignment',
        },
        {
          'title': 'Live Class Attended',
          'description': 'Physics – Motion',
          'time': '6:00 PM',
          'type': 'class',
        },
      ],
      'Thursday, January 1, 2026': [
        {
          'title': 'Quiz Completed',
          'description': 'Chemistry – Acids & Bases',
          'time': '4:15 PM',
          'type': 'quiz',
        },
      ],
    };

    isLoading.value = false;
  }
}
