import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

import '../../../core/services/package_completion_api_service.dart';
import '../../../main.dart';
import '../views/pdf_viewer_page.dart';

class PackageCompletionReportController extends GetxController {
  var isLoading = false.obs;
  var packages = ServiceLocator.get<PackageCompletionApiService>();
  var packageList = <Map<String, dynamic>>[].obs;
  var subjects = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    loadSubjects();
    super.onInit();
  }


  Future<void> loadSubjects() async {
    isLoading.value = true;
    try {
      final response = await packages.getSubjects();

      subjects.value =
          (response['data']['subjects'] ?? []).cast<Map<String, dynamic>>();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load subjects');
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> loadData(String subjectId) async {
    isLoading.value = true;
    try {
      var response = await packages.getPackageCompletionReport(subjectId);

      if (response['status'] == true) {
        final data = response['data'];
        packageList.value = List<Map<String, dynamic>>.from(
          data['packages'],
        );
      }
    } catch (e) {
      AppSnackbar.show(e.toString(),type: SnackType.error);
      // Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

   void openPackagePdf(String url) async {
    navigatorKey.currentContext!.push('/pdf-viewer', extra: url);
  }

}

