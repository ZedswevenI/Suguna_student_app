import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportController extends GetxController {
  var isLoading = false.obs;
  var studentName = 'AARADHYA SANVI'.obs;
  var enrolmentNo = '7051622460001'.obs;

  var selectedArea = ''.obs;
  var isNewTicket = true.obs;
  var supportTickets = <Map<String, dynamic>>[].obs;

  final subjectController = TextEditingController();
  final detailsController = TextEditingController();
  final securityCodeController = TextEditingController();

  var securityCode = ''.obs;
  var securityCodeImage = ''.obs;

  // Available support areas
  final List<String> supportAreas = [
    'Technical Support',
    'Academic Support',
    'Fee Related',
    'General Inquiry',
    'Other',
  ];

  @override
  void onInit() {
    super.onInit();
    generateSecurityCode();
    if (!isNewTicket.value) {
      loadSupportTickets();
    }
  }

  @override
  void onClose() {
    subjectController.dispose();
    detailsController.dispose();
    securityCodeController.dispose();
    super.onClose();
  }

  void generateSecurityCode() {
    final random = Random();
    final code = (1000000 + random.nextInt(9000000)).toString();
    securityCode.value = code;
    securityCodeImage.value = code; // In a real app, this would be an image URL
  }

  void refreshSecurityCode() {
    generateSecurityCode();
    securityCodeController.clear();
  }

  void toggleTicketView(bool isNew) {
    isNewTicket.value = isNew;
    if (!isNew) {
      loadSupportTickets();
    }
  }

  Future<void> loadSupportTickets() async {
    isLoading.value = true;
    try {
      // TODO: Implement API call to load support tickets
      await Future.delayed(const Duration(seconds: 1));
      supportTickets.value = [
        {
          'id': '1',
          'subject': 'Technical Issue',
          'status': 'Open',
          'date': '2024-01-15',
        },
      ];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load support tickets');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitTicket() async {
    if (selectedArea.value.isEmpty) {
      Get.snackbar('Error', 'Please select an area');
      return;
    }
    if (subjectController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter a subject');
      return;
    }
    if (detailsController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter details');
      return;
    }
    if (securityCodeController.text != securityCode.value) {
      Get.snackbar('Error', 'Invalid security code');
      return;
    }

    isLoading.value = true;
    try {
      // TODO: Implement API call to submit ticket
      await Future.delayed(const Duration(seconds: 1));
      Get.snackbar('Success', 'Support ticket created successfully');
      subjectController.clear();
      detailsController.clear();
      securityCodeController.clear();
      selectedArea.value = '';
      generateSecurityCode();
      loadSupportTickets();
    } catch (e) {
      Get.snackbar('Error', 'Failed to create support ticket');
    } finally {
      isLoading.value = false;
    }
  }
}
