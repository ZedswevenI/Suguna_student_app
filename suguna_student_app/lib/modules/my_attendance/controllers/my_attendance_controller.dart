import 'package:get/get.dart';


class MyAttendanceController extends GetxController {
  var isLoading = false.obs;

  var selectedTab = 0.obs; // 👈 0 = Report, 1 = Percentage


  var studentName = 'AARADHYA SANVI'.obs;
  var enrolmentNo = '7051622460001'.obs;
  var batchCode = 'MDUTW46H01'.obs;

  var attendanceByDate = <String, List<Map<String, dynamic>>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadAttendanceData();
  }

  Future<void> loadAttendanceData() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    attendanceByDate.value = {
      'Friday, January 2, 2026': [
        {
          'faculty': 'MTS',
          'venue': 'MVM',
          'time': '17:20-18:50',
          'status': 'NA',
        },
        {
          'faculty': 'CAS12',
          'venue': 'MVM',
          'time': '19:00-20:30',
          'status': 'Present',
        },
      ],
      'Saturday, December 27, 2025': [
        {
          'faculty': 'MTS',
          'venue': 'ONLINE',
          'time': '17:20-18:50',
          'status': 'Absent',
        },
        {
          'faculty': 'BMM1',
          'venue': 'MVM',
          'time': '19:00-20:30',
          'status': 'Present',
        },
      ],
    };

    isLoading.value = false;
  }

  /// ============================
  /// Attendance Summary
  /// ============================
  int get totalClasses {
    int total = 0;
    attendanceByDate.forEach((_, list) => total += list.length);
    return total;
  }

  int get presentClasses {
    int count = 0;
    attendanceByDate.forEach((_, list) {
      for (var r in list) {
        if ((r['status'] ?? '').toString().toLowerCase() == 'present') {
          count++;
        }
      }
    });
    return count;
  }

  int get absentClasses => totalClasses - presentClasses;

  double get attendancePercentage {
    if (totalClasses == 0) return 0;
    return (presentClasses / totalClasses) * 100;
  }
}
