import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/fiis_api_service.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

class MyFiisController extends GetxController {
  var isLoading = false.obs;
  var fiisData = <Map<String, dynamic>>[].obs;

  var fisApiService  = ServiceLocator.get<FiisApiService>();
  @override
  void onInit() {
    super.onInit();
    loadFiisData();
  }

  Future<void> loadFiisData() async {
    isLoading.value = true;
    try {
     var response =  await fisApiService.getFiisData();
     final List materials = response['data']['materials'] ?? [];
     fiisData.value = materials.cast<Map<String, dynamic>>();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load FIIS data');
    } finally {
      isLoading.value = false;
    }
  }

  void onFileClicked(String url) {
    // TODO: Add your logic here — e.g. open in browser, download, or launch PDF viewer
    // Example:
    // await launchUrl(Uri.parse(url));
  }
}

