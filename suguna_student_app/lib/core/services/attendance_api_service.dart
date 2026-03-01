import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

/// API Service for Attendance Module
class AttendanceApiService extends ApiService {
  AuthApiService authApiService = AuthApiService();
  Future<Map<String, dynamic>> getAttendance({
    String? date,
  }) async {
    try {
      final response = await post(
        '/student/getattendance',
        body: {
          "tenantId": authApiService.tenantId,
          "studentNo": authApiService.admissionNo,
          "date": date
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get attendance summary
  Future<Map<String, dynamic>> getAttendanceSummary() async {
    try {
      final response = await get('/attendance/summary');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get attendance by date
  Future<Map<String, dynamic>> getAttendanceByDate(String date) async {
    try {
      final response = await get(
        '/attendance',
        queryParameters: {'date': date},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

