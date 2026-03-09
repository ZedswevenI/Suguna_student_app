import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

/// API Service for Package Completion Report Module
class PackageCompletionApiService extends ApiService {
  /// Get package completion report
  AuthApiService authApiService = AuthApiService();
  Future<Map<String, dynamic>> getPackageCompletionReport(String subjectId) async {
    try {
      final response = await post('/ims/package/students',body:  {
        'tenantId' : authApiService.tenantId ,
        'studentNo' :  authApiService.admissionNo,
        'subjectId': subjectId
      });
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

  Future<Map<String, dynamic>> getSubjects() async {
    return await post(
      '/ims/package/students/report',
      body: {
        'tenantId': authApiService.tenantId,
        'studentNo': authApiService.admissionNo,
      },
    );
  }
}

