import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Attendance Module
class AttendanceApiService extends ApiService {
  /// Get attendance data
  Future<Map<String, dynamic>> getAttendance({
    String? startDate,
    String? endDate,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (startDate != null) {
        queryParams['start_date'] = startDate;
      }
      if (endDate != null) {
        queryParams['end_date'] = endDate;
      }
      
      final response = await get(
        '/attendance',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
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

