import 'package:get/get.dart';

class MyPerformanceReportController extends GetxController {
  var isLoading = false.obs;

  var subjects = [
    "Mathematics",
    "Science",
    "English",
    "Overall",
  ];

  var selectedSubjectIndex = 0.obs;

  Map<String, dynamic> get selectedReport => {
    "date": "Tue 1 Jul 2025",
    "title": "Rational Numbers",
    "description": "Class - 08 Maths Chap Test",
    "subject": subjects[selectedSubjectIndex.value],
    "myScore": "32 / 60",
    "highest": "60",
    "average": "47.59",
  };
}
