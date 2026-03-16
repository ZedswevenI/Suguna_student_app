
import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/attendance_api_service.dart';

import '../../../core/services/service_locator.dart';


class MyAttendanceController extends GetxController {
  var isLoading = false.obs;

  var selectedTab = 0.obs; // 👈 0 = Report, 1 = Percentage

  var attendanceService  = ServiceLocator.get<AttendanceApiService>();
  var selectedDate = DateTime.now().obs;
  var attendanceList = <Map<String, dynamic>>[].obs;

  Map<String,dynamic>? summaryData;

  @override
  void onInit() {
    super.onInit();
    loadAttendance(selectedDate.value);
    loadSummary(selectedDate.value);
  }

  Future<void> loadSummary(DateTime date) async {
    final response = await attendanceService.getAttendanceSummary();
    if(response['status']) {
      summaryData = response['data']['summary'];
    }
  }

  Future<void> loadAttendance(DateTime date) async {
    try {
      isLoading.value = true;

      final formattedDate = DateTime.utc(
        date.year,
        date.month,
        date.day,
        0,
        0,
        0,
      ).millisecondsSinceEpoch.toString();

      final response = await attendanceService.getAttendance(
        date: formattedDate,
      );

      if (response['status'] == true) {
        final data = response['data'];
        final List attendance = data['attendance'];
        attendanceList.value = attendance.map((item) {
          return {
            'faculty': item['faculty']?['staffCode'] ?? '',
            'period': item['periodNo']?.toString() ?? '',
            'topic': item['topicTaught'] ?? '',
            'status': item['status'] ?? '',
            'remarks': item['feedback'] ?? '',
            'time': "${item['time']['startLabel'] ?? ''} - ${item['time']['endLabel'] ?? ''}",
          };
        }).toList();
      } else {
        attendanceList.clear();
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// ============================
  /// Attendance Summary
  /// ============================
  int get totalClasses {
    int total = 0;
    // attendanceByDate.forEach((_, list) => total += list.length);
    return total;
  }

  int get presentClasses {
    int count = 0;
    // attendanceByDate.forEach((_, list) {
    //   for (var r in list) {
    //     if ((r['status'] ?? '').toString().toLowerCase() == 'present') {
    //       count++;
    //     }
    //   }
    // });
    return count;
  }

  int get absentClasses => totalClasses - presentClasses;

  double get attendancePercentage {
    if (totalClasses == 0) return 0;
    return (presentClasses / totalClasses) * 100;
  }
}
