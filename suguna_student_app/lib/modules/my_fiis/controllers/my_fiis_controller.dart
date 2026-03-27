import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:suguna_student_app/core/services/fiis_api_service.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';
import 'package:suguna_student_app/main.dart';

class MyFiisController extends GetxController {
  var isLoading = false.obs;

  var fiisData = <Map<String, dynamic>>[].obs;
  var subjects = <Map<String, dynamic>>[].obs;

  var fisApiService = ServiceLocator.get<FiisApiService>();

  @override
  void onInit() {
    super.onInit();
    loadSubjects();
  }


  /// Load Subjects
  Future<void> loadSubjects() async {
    isLoading.value = true;
    try {

      final response = await fisApiService.getFiisSubjects();

      subjects.value =
          (response['data']['subjects'] ?? []).cast<Map<String, dynamic>>();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load subjects');
    } finally {
      isLoading.value = false;
    }
  }

  /// Load materials
  Future<void> loadFiisData(String subjectId) async {
    isLoading.value = true;
    try {
      final response = await fisApiService.getFiisData(subjectId);

      final List materials = response['data']['materials'] ?? [];

      fiisData.value = materials
          .where((m) => m['subjectId']?['_id'] == subjectId)
          .cast<Map<String, dynamic>>()
          .toList();
    } finally {
      isLoading.value = false;
    }
  }

  void onFileClicked(String url) {
    navigatorKey.currentContext!.push('/pdf-viewer', extra: url);
  }
}