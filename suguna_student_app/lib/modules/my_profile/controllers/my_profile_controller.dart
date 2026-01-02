import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/services/profile_api_service.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';
import 'package:suguna_student_app/core/services/api_service.dart';

class MyProfileController extends GetxController {
  final _apiService = ServiceLocator.get<ProfileApiService>();
  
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
      final response = await _apiService.getProfile();
      
      // Extract data from response
      // Adjust based on your API response structure
      if (response['success'] == true && response['data'] != null) {
        profileData.value = response['data'] as Map<String, dynamic>;
      } else {
        // Fallback to sample data for development
        profileData.value = {
          'name': 'AARADHYA SANVI',
          'enrolmentNo': '7051622460001',
          'programName':
              'UDAYA - Two Year Classroom Program for NTSE-Regular Week Contact Classes',
          'batchCode': 'MDUTW46H01',
          'studyCentre': '(61) Chennai (Kilpauk)',
        };
      }
    } on ApiException catch (e) {
      Get.snackbar(AppStrings.error, e.message);
    } catch (e) {
      Get.snackbar(AppStrings.error, AppStrings.profileLoadFailed);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    isLoading.value = true;
    try {
      final response = await _apiService.updateProfile(
        profileData: Map<String, dynamic>.from(profileData),
      );
      
      if (response['success'] == true) {
        Get.snackbar(AppStrings.success, AppStrings.profileUpdated);
        // Reload profile data
        await loadProfileData();
      } else {
        Get.snackbar(AppStrings.error, AppStrings.profileUpdateFailed);
      }
    } on ApiException catch (e) {
      Get.snackbar(AppStrings.error, e.message);
    } catch (e) {
      Get.snackbar(AppStrings.error, AppStrings.profileUpdateFailed);
    } finally {
      isLoading.value = false;
    }
  }
}
