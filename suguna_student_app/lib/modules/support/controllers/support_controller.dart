import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';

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
    AppStrings.technicalSupport,
    AppStrings.academicSupport,
    AppStrings.feeRelated,
    AppStrings.generalInquiry,
    AppStrings.other,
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
      Get.snackbar(AppStrings.error, AppStrings.supportTicketsLoadFailed);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitTicket() async {
    if (selectedArea.value.isEmpty) {
      Get.snackbar(AppStrings.error, AppStrings.selectArea);
      return;
    }
    if (subjectController.text.isEmpty) {
      Get.snackbar(AppStrings.error, AppStrings.enterSubject);
      return;
    }
    if (detailsController.text.isEmpty) {
      Get.snackbar(AppStrings.error, AppStrings.enterDetails);
      return;
    }
    if (securityCodeController.text != securityCode.value) {
      Get.snackbar(AppStrings.error, AppStrings.invalidSecurityCode);
      return;
    }

    isLoading.value = true;
    try {
      // TODO: Implement API call to submit ticket
      await Future.delayed(const Duration(seconds: 1));
      Get.snackbar(AppStrings.success, AppStrings.ticketCreated);
      subjectController.clear();
      detailsController.clear();
      securityCodeController.clear();
      selectedArea.value = '';
      generateSecurityCode();
      loadSupportTickets();
    } catch (e) {
      Get.snackbar(AppStrings.error, AppStrings.ticketCreateFailed);
    } finally {
      isLoading.value = false;
    }
  }
}
