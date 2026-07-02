import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/performance_api_service.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

class MyPerformanceReportController extends GetxController {
  final performanceApi = ServiceLocator.get<PerformanceApiService>();

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  var academicYear = ''.obs;
  var summary = <String, dynamic>{}.obs;
  var staffRemarks = <Map<String, dynamic>>[].obs;
  var assignments = <Map<String, dynamic>>[].obs;
  var mockExams = <Map<String, dynamic>>[].obs;
  var schoolExams = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    academicYear.value = performanceApi.getCurrentAcademicYear();
    loadPerformance();
    super.onInit();
  }

  Future<void> loadPerformance() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final response = await performanceApi.getMyPerformance(
        academicYear: academicYear.value,
      );

      if (response['status'] == true && response['data'] != null) {
        final data = response['data'] as Map<String, dynamic>;
        summary.value =
            Map<String, dynamic>.from(data['summary'] ?? {});
        staffRemarks.value =
            List<Map<String, dynamic>>.from(data['staffRemarks'] ?? []);
        assignments.value =
            List<Map<String, dynamic>>.from(data['assignments'] ?? []);
        mockExams.value =
            List<Map<String, dynamic>>.from(data['mockExams'] ?? []);
        schoolExams.value =
            List<Map<String, dynamic>>.from(data['schoolExams'] ?? []);
      } else {
        errorMessage.value = 'No performance data found';
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  String formatValue(dynamic value, {String suffix = ''}) {
    if (value == null) return '-';
    if (value is num) {
      final text = value % 1 == 0
          ? value.toInt().toString()
          : value.toStringAsFixed(1);
      return '$text$suffix';
    }
    return '$value$suffix';
  }

  String formatDate(dynamic millis) {
    if (millis == null) return '';
    final date = DateTime.fromMillisecondsSinceEpoch(
      millis is int ? millis : int.tryParse(millis.toString()) ?? 0,
    );
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
