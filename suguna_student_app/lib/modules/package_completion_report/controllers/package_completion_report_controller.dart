import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:suguna_student_app/core/services/app_snackbar.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';

import '../../../core/services/package_completion_api_service.dart';
import '../views/pdf_viewer_page.dart';

class PackageCompletionReportController extends GetxController {
  var isLoading = false.obs;
  var packages = ServiceLocator.get<PackageCompletionApiService>();
  var packageList = <Map<String, dynamic>>[].obs;
  @override
  void onInit() {
    loadData();
    super.onInit();
  }



  Future<void> loadData() async {
    isLoading.value = true;
    try {
      var response = await packages.getPackageCompletionReport();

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

  Future<String?> openPackagePdf(String url) async {
    isLoading.value = true;

    try {
      final filePath =
      await downloadPdf(url, 'package_${DateTime.now().millisecondsSinceEpoch}.pdf');

      return filePath;
    } catch (e) {
      return null;
    } finally {
      isLoading.value = false;
    }
  }


  Future<String?> openCompletionReport() async {
    isLoading.value = true;

    try {
      const pdfUrl =
          'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf';

      final filePath =
      await downloadPdf(pdfUrl, 'completion_report.pdf');

      return filePath; // ✅ return result
    } catch (e) {
      return null;
    } finally {
      isLoading.value = false;
    }
  }


  Future<String> downloadPdf(String url, String fileName) async {
    final response = await http.get(Uri.parse(url));

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName');

    await file.writeAsBytes(response.bodyBytes);
    return file.path;
  }

}

