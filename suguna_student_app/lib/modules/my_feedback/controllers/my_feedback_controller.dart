import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyFeedbackController extends GetxController {
  var isLoading = false.obs;
  var feedbackList = <Map<String, dynamic>>[].obs;
  final feedbackController = TextEditingController();
  final rating = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    loadFeedback();
  }

  @override
  void onClose() {
    feedbackController.dispose();
    super.onClose();
  }

  Future<void> loadFeedback() async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to load feedback
      await Future.delayed(const Duration(seconds: 1));
      feedbackList.value = [
        {
          'id': '1',
          'feedback': 'Great app experience!',
          'rating': 5.0,
          'date': '2024-01-15',
        },
      ];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load feedback');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitFeedback() async {
    if (feedbackController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter your feedback');
      return;
    }
    if (rating.value == 0) {
      Get.snackbar('Error', 'Please provide a rating');
      return;
    }
    isLoading.value = true;
    try {
      // TODO: Implement API call to submit feedback
      await Future.delayed(const Duration(seconds: 1));
      Get.snackbar('Success', 'Feedback submitted successfully');
      feedbackController.clear();
      rating.value = 0.0;
      loadFeedback();
    } catch (e) {
      Get.snackbar('Error', 'Failed to submit feedback');
    } finally {
      isLoading.value = false;
    }
  }
}

