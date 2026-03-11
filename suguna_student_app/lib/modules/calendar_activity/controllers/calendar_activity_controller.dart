import 'package:get/get.dart';
import 'package:suguna_student_app/core/models/calendar_activity_model.dart';
import 'package:suguna_student_app/core/services/calendar_api_service.dart';

class CalendarActivityController extends GetxController {
  final CalendarApiService _apiService = CalendarApiService();
  
  var isLoading = false.obs;
  var activities = <CalendarActivityModel>[].obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchActivities();
  }

  Future<void> fetchActivities() async {
    try {
      isLoading.value = true;
      error.value = '';
      
      final response = await _apiService.getActivityList();
      if (response['status'] == true && response['data'] != null) {
        final List<dynamic> dataList = response['data'];
        activities.value = dataList
            .map((item) => CalendarActivityModel.fromJson(item))
            .toList();
      } else {
        error.value = response['message'] ?? 'Failed to load activities';
      }
    } catch (e) {
      error.value = 'An error occurred while fetching activities: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshActivities() async {
    await fetchActivities();
  }
}
