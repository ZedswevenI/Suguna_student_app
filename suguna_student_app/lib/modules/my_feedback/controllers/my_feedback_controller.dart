import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/main.dart';
import 'package:suguna_student_app/core/services/api_service.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';
import 'package:suguna_student_app/core/services/feedback_api_service.dart';
import 'package:suguna_student_app/core/services/profile_api_service.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';
import 'package:suguna_student_app/modules/home/controllers/home_controller.dart';

class MyFeedbackController extends GetxController {
  final _feedbackService = ServiceLocator.get<FeedbackApiService>();
  final _authService = AuthApiService();

  // Observable variables
  var isLoading = false.obs;
  var isSubmitting = false.obs;
  
  // Profile data
  var profileData = <String, dynamic>{}.obs;
  
  // Active feedback forms
  var activeForms = <Map<String, dynamic>>[].obs;
  
  // Selected staff (if staff-based feedback)
  var selectedStaff = Rxn<Map<String, dynamic>>();

  // Flag to show teacher selection list as a sub-view
  var isSelectingStaff = false.obs;
  
  // Answers mapping: { fieldId: { 'fieldId': '...', 'fieldValue': '...' } }
  var answers = <String, Map<String, dynamic>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    initialLoad();
  }

  Future<void> initialLoad() async {
    isLoading.value = true;
    try {
      await fetchProfile();
      await loadActiveFeedback();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProfile() async {
    try {
      final profileService = ServiceLocator.get<ProfileApiService>();
      final response = await profileService.getProfile();
      if (response['status'] == true && response['data'] != null) {
        profileData.value = response['data'] as Map<String, dynamic>;
      }
    } catch (e) {
      debugPrint("Error fetching profile in Feedback: $e");
    }
  }

  Future<void> loadActiveFeedback() async {
    try {
      final batchCode = profileData['batchCode'] ?? '';
      final studentId = profileData['studentId'] ?? profileData['student']?['_id'] ?? '';
      
      final response = await _feedbackService.getActiveFeedback(
        entiId: _authService.tenantId ?? '',
        studentId: studentId,
        batchCode: batchCode,
      );

      if (response['status'] == true && response['data'] != null) {
        activeForms.value = List<Map<String, dynamic>>.from(response['data']);

        // Auto-select first staff if available and none selected yet
        if (selectedStaff.value == null && activeForms.isNotEmpty) {
          final firstForm = activeForms.first;
          final staffList = List<Map<String, dynamic>>.from(firstForm['staffPending'] ?? []);
          if (staffList.isNotEmpty) {
            selectedStaff.value = staffList.first;
          }
        }
      }
    } on ApiException catch (e) {
      AppSnackbar.show(e.message, type: SnackType.error);
    } catch (e) {
      AppSnackbar.show('Failed to load active feedback', type: SnackType.error);
    }
  }

  void selectStaff(Map<String, dynamic> staff) {
    selectedStaff.value = staff;
    isSelectingStaff.value = false;
    // Reset answers when switching staff
    answers.clear();
  }

  void setAnswer(String fieldId, String value) {
    answers[fieldId] = {
      'fieldId': fieldId,
      'fieldValue': value,
    };
  }

  Future<void> submitFeedback(String formId) async {
    // Validate that all questions in the form have answers
    final currentForm = activeForms.firstWhere((f) => f['_id'] == formId);
    final questions = List<Map<String, dynamic>>.from(currentForm['questions'] ?? []);
    
    for (var q in questions) {
      if (!answers.containsKey(q['fieldId'])) {
        AppSnackbar.show('Please answer all questions', type: SnackType.error);
        return;
      }
    }

    isSubmitting.value = true;
    try {
      final batchCode = profileData['batchCode'] ?? '';
      final studentId = profileData['studentId'] ?? profileData['student']?['_id'] ?? '';
      final admissionNo = profileData['admissionNo'] ?? '';

      final response = await _feedbackService.submitStudentFeedback(
        entiId: _authService.tenantId ?? '',
        studentId: studentId,
        admissionNo: admissionNo,
        formId: formId,
        batchCode: batchCode,
        staffId: selectedStaff.value?['staffId'],
        answers: answers.values.toList(),
      );

      if (response['status'] == true) {
        AppSnackbar.show('Feedback submitted successfully', type: SnackType.success);
        answers.clear();
        selectedStaff.value = null; // Clear current selection to trigger auto-selection of next staff
        
        await loadActiveFeedback();

        // Check if all feedback is completed
        bool anyPending = false;
        if (activeForms.isNotEmpty) {
          for (var form in activeForms) {
            final staffPending = form['staffPending'];
            if (staffPending is List && staffPending.isNotEmpty) {
              anyPending = true;
              break;
            }
          }
        }

        if (!anyPending || activeForms.isEmpty) {
          // Refresh home profile to update feedbackEnabled flag
          try {
            final homeController = Get.find<HomeController>();
            await homeController.fetchProfile();
          } catch (e) {
            debugPrint("HomeController not found or error fetching profile: $e");
          }
          
          // Return to home - using navigatorKey to ensure we pop correctly without GetMaterialApp
          await Future.delayed(const Duration(milliseconds: 500));
          navigatorKey.currentState?.pop();
        }
      } else {
        AppSnackbar.show(response['message'] ?? 'Failed to submit feedback', type: SnackType.error);
      }
    } on ApiException catch (e) {
      debugPrint("ApiException during feedback submission: ${e.message}");
      AppSnackbar.show(e.message, type: SnackType.error);
    } catch (e, stack) {
      debugPrint("Error during feedback submission: $e");
      debugPrint(stack.toString());
      AppSnackbar.show('An error occurred during submission', type: SnackType.error);
    } finally {
      isSubmitting.value = false;
    }
  }
}

