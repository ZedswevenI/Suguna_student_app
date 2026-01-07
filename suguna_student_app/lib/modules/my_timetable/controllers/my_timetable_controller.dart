import 'package:get/get.dart';

class MyTimetableController extends GetxController {
  var isLoading = false.obs;
  var studentName = 'AARADHYA SANVI'.obs;
  var enrolmentNo = '7051622460001'.obs;
  var batchCode = 'MDUTW46H01'.obs;
  
  var selectedDateIndex = 0.obs;
  var availableDates = <Map<String, dynamic>>[].obs;
  var timetableData = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadTimetableData();
  }

  Future<void> loadTimetableData() async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to load timetable data
      await Future.delayed(const Duration(seconds: 1));
      
      // Sample dates
      availableDates.value = [
        {'label': 'Fri 2 Jan', 'date': 'Today'},
        {'label': 'Sat 3 Jan', 'date': 'Tue'},
        {'label': 'Sat 4 Jan', 'date': 'Wed'},
        {'label': 'Sat 5 Jan', 'date': 'Thu'},
        {'label': 'Sat 6 Jan', 'date': 'Fri'},
        {'label': 'Sat 7 Jan', 'date': 'Sat'},
      ];

      // Load timetable for selected date
      loadTimetableForDate(availableDates[selectedDateIndex.value]['date']);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load timetable');
    } finally {
      isLoading.value = false;
    }
  }

  void selectDate(int index) {
    selectedDateIndex.value = index;
    loadTimetableForDate(availableDates[index]['date']);
  }

  Future<void> loadTimetableForDate(String date) async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to load timetable for specific date
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Sample timetable data
      timetableData.value = [
        {
          'batchCode': 'MDUTW46H01',
          'venue': 'MVM',
          'description': '',
          'timing': '17:20-18:50',
          'faculty': 'MTS',
        },
        {
          'batchCode': 'MDUTW46H01',
          'venue': 'MVM',
          'description': '',
          'timing': '19:00-20:30',
          'faculty': 'CAS12',
        },
      ];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load timetable for date');
    } finally {
      isLoading.value = false;
    }
  }
}

