import 'package:get/get.dart';

class MyProfileController extends GetxController {
  var isLoading = false.obs;
  var profileData = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfileData();
  }

  Future<void> loadProfileData() async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to load profile data
      await Future.delayed(const Duration(seconds: 1));
      profileData.value = {
        'name': 'AARADHYA SANVI',
        'enrolmentNo': '7051622460001',
        'programName':
            'UDAYA - Two Year Classroom Program for NTSE-Regular Week Contact Classes',
        'batchCode': 'MDUTW46H01',
        'studyCentre': '(61) Chennai (Kilpauk)',
      };
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile data');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to update profile
      await Future.delayed(const Duration(seconds: 1));
      Get.snackbar('Success', 'Profile updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile');
    } finally {
      isLoading.value = false;
    }
  }
}
