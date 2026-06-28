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

  // Full staff list (pending + submitted) for display
  var allStaff = <Map<String, dynamic>>[].obs;

  // Locally tracked submitted staff IDs
  var submittedStaffIds = <String>{}.obs;

  // Selected staff (if staff-based feedback)
  var selectedStaff = Rxn<Map<String, dynamic>>();

  // Flag to show teacher selection list as a sub-view
  var isSelectingStaff = false.obs;

  // Answers mapping: { fieldId: { 'fieldId': '...', 'fieldValue': '...' } }
  var answers = <String, Map<String, dynamic>>{}.obs;

  // Remarks for the feedback form
  var remarks = ''.obs;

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

        if (activeForms.isNotEmpty) {
          final firstForm = activeForms.first;
          final pending = List<Map<String, dynamic>>.from(firstForm['staffPending'] ?? []);

          // Populate allStaff only on first load
          if (allStaff.isEmpty && pending.isNotEmpty) {
            allStaff.value = pending;
          }

          // Auto-select first pending staff on initial load only
          if (selectedStaff.value == null && pending.isNotEmpty) {
            selectedStaff.value = pending.first;
          }
        }
      }
    } on ApiException catch (e) {
      AppSnackbar.show(e.message, type: SnackType.error);
    } catch (e) {
      AppSnackbar.show('Failed to load active feedback', type: SnackType.error);
    }
  }

  bool get isLastPendingStaff {
    if (allStaff.isEmpty) return true;
    final pendingCount = allStaff
        .where((s) => !submittedStaffIds.contains(s['staffId'] as String?))
        .length;
    return pendingCount <= 1;
  }

  void selectStaff(Map<String, dynamic> staff) {
    final staffId = staff['staffId'] as String?;
    if (staffId != null && submittedStaffIds.contains(staffId)) {
      AppSnackbar.show('Feedback already submitted for this staff', type: SnackType.error);
      return;
    }
    selectedStaff.value = staff;
    isSelectingStaff.value = false;
    answers.clear();
    remarks.value = '';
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
      final fieldId = q['fieldId'] as String;
      final value = answers[fieldId]?['fieldValue'] as String?;
      if (value == null || value.trim().isEmpty) {
        AppSnackbar.show('Please answer all questions', type: SnackType.error);
        return;
      }
    }

    isSubmitting.value = true;
    try {
      final batchCode = profileData['batchCode'] ?? '';
      final studentId = profileData['studentId'] ?? profileData['student']?['_id'] ?? '';
      final admissionNo = profileData['admissionNo'] ?? '';

      final submittedStaffId = selectedStaff.value?['staffId'] as String?;

      final response = await _feedbackService.submitStudentFeedback(
        entiId: _authService.tenantId ?? '',
        studentId: studentId,
        admissionNo: admissionNo,
        formId: formId,
        batchCode: batchCode,
        staffId: submittedStaffId,
        remarks: remarks.value.trim(),
        answers: answers.values.toList(),
      );

      if (response['status'] == true) {
        AppSnackbar.show('Feedback submitted successfully', type: SnackType.success);

        // Track submitted staff and reset form state
        if (submittedStaffId != null) {
          submittedStaffIds.add(submittedStaffId);
        }
        answers.clear();
        remarks.value = '';
        selectedStaff.value = null;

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

          await Future.delayed(const Duration(milliseconds: 500));
          navigatorKey.currentState?.pop();
        } else {
          // Auto-advance to next pending staff
          final nextPending = List<Map<String, dynamic>>.from(
            activeForms.first['staffPending'] ?? [],
          );
          if (nextPending.isNotEmpty) {
            selectedStaff.value = nextPending.first;
            isSelectingStaff.value = false;
          }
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

