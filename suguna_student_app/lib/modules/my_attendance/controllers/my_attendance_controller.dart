import 'package:get/get.dart';

class MyAttendanceController extends GetxController {
  var isLoading = false.obs;
  var studentName = 'AARADHYA SANVI'.obs;
  var enrolmentNo = '7051622460001'.obs;
  var batchCode = 'MDUTW46H01'.obs;
  
  // Attendance records grouped by date
  var attendanceByDate = <String, List<Map<String, dynamic>>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadAttendanceData();
  }

  Future<void> loadAttendanceData() async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to load attendance data
      await Future.delayed(const Duration(seconds: 1));
      
      // Sample data grouped by date
      attendanceByDate.value = {
        'Friday, January 2, 2026': [
          {
            'faculty': 'MTS',
            'venue': 'MVM',
            'time': '17:20-18:50',
            'status': 'NA', // Present/Absent status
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
            'status': 'NA',
          },
          {
            'faculty': 'BMM1',
            'venue': 'MVM',
            'time': '19:00-20:30',
            'status': 'NA',
          },
        ],
      };
    } catch (e) {
      Get.snackbar('Error', 'Failed to load attendance data');
    } finally {
      isLoading.value = false;
    }
  }
}

