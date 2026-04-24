import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suguna_student_app/core/resources/app_strings.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/support_api_service.dart';

import '../../../core/services/service_locator.dart';

class SupportController extends GetxController {
  var isLoading = false.obs;
  var supportService  = ServiceLocator.get<SupportApiService>();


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
    "FEES",
    "TIMETABLE",
    "PTM",
    "BOOKS_AND_STUDY",
    "EXAMINATION",
    "ACADEMICS",
    'TAB'
    "GENERAL",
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

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/"
        "${date.month.toString().padLeft(2, '0')}/"
        "${date.year}";
  }

  Future<void> loadSupportTickets() async {
    isLoading.value = true;
    try {
      var response =  await supportService.getTickets();
      if (response['status'] == true) {
        final List tickets = response['data'];
        supportTickets.value = tickets.map((ticket) {
          final requestedDate =
          DateTime.fromMillisecondsSinceEpoch(ticket['requestedAt']);
          return {
            'id': ticket['ticketId'] ?? '',
            'area': ticket['area'] ?? '',
            'subject': ticket['issueSubject'] ?? '',
            'details': ticket['issueDetails'] ?? '',
            'status': ticket['status'] ?? '',
            'priority': ticket['priority'] ?? '',
            'date': _formatDate(requestedDate),
            'assignedTo':
            ticket['assignedStaffId']?['staffName'] ?? '',
            'feedback': ticket['feedback'] ?? '',
          };
        }).toList();
      }
    } catch (e) {
      Get.snackbar(AppStrings.error, AppStrings.supportTicketsLoadFailed);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitTicket() async {
    if (selectedArea.value.isEmpty) {
      AppSnackbar.show(AppStrings.selectArea,type: SnackType.error);
      return;
    }
    if (subjectController.text.isEmpty) {
      AppSnackbar.show(AppStrings.enterSubject,type: SnackType.error);

      return;
    }
    if (detailsController.text.isEmpty) {
      AppSnackbar.show(AppStrings.enterDetails,type: SnackType.error);
      return;
    }

    isLoading.value = true;
    try {
      var response =  await supportService.createTicket(area: selectedArea.value, subject: subjectController.text, details: detailsController.text, securityCode: '');
      AppSnackbar.show(response['message']);
      subjectController.clear();
      detailsController.clear();
      securityCodeController.clear();
      selectedArea.value = '';
      generateSecurityCode();
      loadSupportTickets();
      isLoading.value = false;
    } catch (e) {
      Get.snackbar(AppStrings.error, AppStrings.ticketCreateFailed);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> reopenTicket(String ticketId, String reason) async {
    if (reason.isEmpty) {
      AppSnackbar.show('Please provide a reason for reopening', type: SnackType.error);
      return;
    }

    isLoading.value = true;
    try {
      final response = await supportService.reopenTicket(
        ticketId: ticketId,
        reason: reason,
      );
      if (response['status'] == true) {
        AppSnackbar.show(response['message'] ?? 'Ticket reopened successfully');
        loadSupportTickets();
      } else {
        AppSnackbar.show(response['message'] ?? 'Failed to reopen ticket', type: SnackType.error);
      }
    } catch (e) {
      AppSnackbar.show('Error reopening ticket', type: SnackType.error);
    } finally {
      isLoading.value = false;
    }
  }
}
