import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

/// API Service for Timetable Module
class TimetableApiService extends ApiService {
  /// Get timetable data
  Future<Map<String, dynamic>> getTimetable({
    String? date,
  }) async {
    AuthApiService authApiService = AuthApiService();

    try {
      final response = await post(
        '/student/getimetable',
        body: {
          'tenantId' : authApiService.tenantId ,
          'studentNo' :  authApiService.admissionNo,
          "date": date
        }
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get available dates for timetable
  Future<Map<String, dynamic>> getAvailableDates() async {
    try {
      final response = await get('/timetable/dates');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get timetable for specific date
  Future<Map<String, dynamic>> getTimetableByDate(String date) async {
    try {
      final response = await get(
        '/timetable',
        queryParameters: {'date': date},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

