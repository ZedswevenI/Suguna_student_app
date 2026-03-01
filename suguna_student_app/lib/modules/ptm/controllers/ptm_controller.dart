import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/fiis_api_service.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

class PtmController extends GetxController {
  var isLoading = false.obs;
  var ptmData = <Map<String, dynamic>>[].obs;

  var feedbackControllers = <String, TextEditingController>{};

  var fisApiService = ServiceLocator.get<FiisApiService>();

  @override
  void onInit() {
    super.onInit();
    loadPtm();
  }

  Future<void> loadPtm() async {
    isLoading.value = true;
    try {
      var response = await fisApiService.listPtm();

      if (response['status'] == true) {
        ptmData.value =
        List<Map<String, dynamic>>.from(response['data']);
      }
    } catch (e) {
      AppSnackbar.show(e.toString(),type: SnackType.error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitFeedback(String ptmId, String feedback) async {
    if (feedback.trim().isEmpty) {
      Get.snackbar("Error", "Please enter feedback");
      return;
    }
    try {
      await fisApiService.submitParentFeedback({
        "ptmId": ptmId,
        "prePtmFeedback": feedback,
      });
      AppSnackbar.show("Feedback submitted");
      await loadPtm(); // refresh list
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  String formatDate(int millis) {
    final date =
    DateTime.fromMillisecondsSinceEpoch(millis);
    return "${date.day}/${date.month}/${date.year}";
  }

  String formatTime(int millis) {
    final date =
    DateTime.fromMillisecondsSinceEpoch(millis);
    return "${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }
}