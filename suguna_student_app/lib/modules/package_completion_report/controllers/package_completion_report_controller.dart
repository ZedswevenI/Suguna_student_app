import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../views/pdf_viewer_page.dart';

class PackageCompletionReportController extends GetxController {
  var isLoading = false.obs;
  var studentName = 'AARADHYA SANVI'.obs;
  var enrolmentNo = '7051622460001'.obs;
  var batchCode = 'MDUTW46H01'.obs;

  @override
  void onInit() {
    super.onInit();
  }

  // Future<void> openCompletionReport() async {
  //   isLoading.value = true;
  //   try {
  //     // TODO: Implement API call to open/generate package completion report
  //     await Future.delayed(const Duration(seconds: 1));
  //     Get.snackbar('Success', 'Opening package completion report...');
  //     // In a real app, this might open a PDF, navigate to a detailed view, etc.
  //   } catch (e) {
  //     Get.snackbar('Error', 'Failed to open package completion report');
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<String?> loadCompletionReportPdf() async {
    isLoading.value = true;

    try {
      const pdfUrl =
          'https://ontheline.trincoll.edu/images/bookdown/sample-local-pdf.pdf';

      final filePath =
      await downloadPdf(pdfUrl, 'completion_report.pdf');

      return filePath;
    } catch (_) {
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

