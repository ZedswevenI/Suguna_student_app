import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

/// API Service for Performance Report Module
class PerformanceApiService extends ApiService {
  AuthApiService authApiService = AuthApiService();

  /// Get my performance report
  Future<Map<String, dynamic>> getMyPerformance({String? academicYear}) async {
    try {
      final response = await post(
        '/student/my-performance',
        body: {
          'tenantId': authApiService.tenantId,
          'studentId': authApiService.getUserData()?['studentId'],
          'academicYear': academicYear ?? getCurrentAcademicYear(),
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Academic year runs June -> May (e.g. "2026-2027")
  String getCurrentAcademicYear() {
    final now = DateTime.now();
    final startYear = now.month >= 6 ? now.year : now.year - 1;
    return '$startYear-${startYear + 1}';
  }
}
