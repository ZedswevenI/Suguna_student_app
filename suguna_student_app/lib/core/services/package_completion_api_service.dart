import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Package Completion Report Module
class PackageCompletionApiService extends ApiService {
  /// Get package completion report
  Future<Map<String, dynamic>> getPackageCompletionReport() async {
    try {
      final response = await get('/package-completion');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get package completion details
  Future<Map<String, dynamic>> getPackageDetails(String packageId) async {
    try {
      final response = await get('/package-completion/$packageId');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Open package completion report (PDF/External link)
  Future<Map<String, dynamic>> openReport(String reportId) async {
    try {
      final response = await get('/package-completion/report/$reportId');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

