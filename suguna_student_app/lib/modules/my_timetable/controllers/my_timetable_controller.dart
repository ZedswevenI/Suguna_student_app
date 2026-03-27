import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';

import '../../../core/services/service_locator.dart';
import '../../../core/services/timetable_api_service.dart';

class MyTimetableController extends GetxController {
  var isLoading = false.obs;
  var selectedDateIndex = 0.obs;
  var availableDates = <Map<String, dynamic>>[].obs;
  var timetableData = <Map<String, dynamic>>[].obs;

  final _apiService = ServiceLocator.get<TimetableApiService>();

  @override
  void onInit() {
    super.onInit();
    // loadTimetableData();
  }

  String _formatLabel(DateTime date) {
    const weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return "${weekDays[date.weekday - 1]} ${date.day}";
  }

  Future<void> loadTimetableData() async {
    isLoading.value = true;
    try {

      final today = DateTime.now();

      final remainingDays = 7 - today.weekday;

      availableDates.value = List.generate(remainingDays + 1, (index) {
        final date = today.add(Duration(days: index));

        return {
          'label': _formatLabel(date),
          'date': date
        };
      });

      // Load timetable for today
      loadTimetableForDate(
          availableDates[selectedDateIndex.value]['date']);

    } catch (e) {
      Get.snackbar('Error', 'Failed to load timetable');
    } finally {
      isLoading.value = false;
    }
  }

  void selectDate(int index) {
    selectedDateIndex.value = index;
    final selectedDate = availableDates[index]['date'] as DateTime;
    loadTimetableForDate(selectedDate);
  }

  Future<void> loadTimetableForDate(DateTime selectedDate) async {
    isLoading.value = true;
    try {
      final formattedDate = DateTime.utc(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
        0,
        0,
        0,
      ).millisecondsSinceEpoch.toString();

      final response = await _apiService.getTimetable(date: formattedDate);
      final data = response['data'];
      final periods = data['periods'] as List;

      timetableData.value = periods.map((period) {
        return {
          'batchCode': data['batchCode'] ?? '',
          'venue': period['venue'] ?? 'N/A',
          'description': period['subjectName'] ?? '',
          'timing': "${(period['time']?['startLabel'] ?? 'N/A')}  - ${ (period['time']?['endLabel'] ?? 'N/A')}",
          'faculty': period['facultyName'] ?? 'N/A',
          'meetingMode': period['mode'] ?? '',
          'zoomUrl': period['zoomUrl'] ?? '',
        };
      }).toList();
      update();
    } catch (e) {
      AppSnackbar.show(e.toString(),type: SnackType.error);
    } finally {
      isLoading.value = false;
    }
  }

  String _generateTiming(Map<String, dynamic> period) {
    if (period['startTime'] != null && period['endTime'] != null) {
      return "${period['startTime']} - ${period['endTime']}";
    }
    return "Time Not Available";
  }
}
