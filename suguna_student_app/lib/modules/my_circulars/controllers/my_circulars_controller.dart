import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

import '../../../core/services/circulars_api_service.dart';

class MyCircularsController extends GetxController {
  var isLoading = false.obs;

  var circularService = ServiceLocator.get<CircularsApiService>();

  // Circulars grouped by date
  var circularsByDate = <String, List<Map<String, dynamic>>>{}.obs;
  var circularReadStatus =
      <String, bool>{}.obs; // Key: circularId, Value: isRead

  @override
  void onInit() {
    super.onInit();
    loadCirculars();
  }

  Future<void> loadCirculars() async {
    isLoading.value = true;

    try {
      final response = await circularService.getCirculars();

      if (response['status'] == true) {
        final List data = response['data'];

        Map<String, List<Map<String, dynamic>>> grouped = {};

        for (var item in data) {
          final publishedAt = item['publishedAt'];
          final date = DateTime.fromMillisecondsSinceEpoch(publishedAt);

          final formattedDate =
              "${_weekday(date.weekday)}, ${_month(date.month)} ${date.day}, ${date.year}";

          final circular = {
            'id': item['circularId'],
            'description': item['details'] ?? '',
            'subject': item['subject'] ?? '',
            'date': date.toIso8601String(),
            'files': item['files'],
          };

          grouped.putIfAbsent(formattedDate, () => []);
          grouped[formattedDate]!.add(circular);

          circularReadStatus[item['circularId']] = item['isRead'] ?? false;
        }

        circularsByDate.value = grouped;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load circulars');
    } finally {
      isLoading.value = false;
    }
  }

  String _weekday(int weekday) {
    const days = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday"
    ];
    return days[weekday - 1];
  }

  String _month(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return months[month - 1];
  }

  void toggleReadStatus(String circularId) async {
    if (circularId.isEmpty) return;
    if( !(circularReadStatus[circularId] ?? false)) {
      circularReadStatus[circularId] = !(circularReadStatus[circularId] ?? false);
      final response = await circularService.markAsRead(circularId);
      AppSnackbar.show(response['message']);
    }
  }

  bool isRead(String circularId) {
    if (circularId.isEmpty) return false;
    return circularReadStatus[circularId] ?? false;
  }
}
