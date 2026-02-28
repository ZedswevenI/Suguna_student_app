import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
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
      if (response['status'] == true && response['data'] != null) {
        profileData.value = response['data'] as Map<String, dynamic>;
        profileData.value = {
          'name': response['data']['student']['name'],
          'enrolmentNo': response['data']['admissionNo'],
          'programName': response['data']['programName'],
          'batchCode': response['data']['programCode'],
          'studyCentre': response['data']['centerName'],
          'goal': 'NEET',
          'preparationMode': 'Online',
        };
      } else {

      }
    } on ApiException catch (e) {
      AppSnackbar.show(e.message,type: SnackType.error);
    } catch (e) {
      AppSnackbar.show( AppStrings.profileLoadFailed,type: SnackType.error);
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
