import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Timetable Module
class TimetableApiService extends ApiService {
  /// Get timetable data
  Future<Map<String, dynamic>> getTimetable({
    String? date,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (date != null) {
        queryParams['date'] = date;
      }
      
      final response = await get(
        '/timetable',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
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

