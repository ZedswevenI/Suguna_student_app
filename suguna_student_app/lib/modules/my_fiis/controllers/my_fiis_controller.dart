import 'package:get/get.dart';

class MyFiisController extends GetxController {
  var isLoading = false.obs;
  var fiisData = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFiisData();
  }

  Future<void> loadFiisData() async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to load FIIS data
      await Future.delayed(const Duration(seconds: 1));
      fiisData.value = [
        {
          'title': 'FIIS Program 1',
          'description': 'Description of FIIS program',
          'status': 'Active',
        },
      ];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load FIIS data');
    } finally {
      isLoading.value = false;
    }
  }
}

