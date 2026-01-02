import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Performance Report Module
class PerformanceApiService extends ApiService {
  /// Get performance report
  Future<Map<String, dynamic>> getPerformanceReport() async {
    try {
      final response = await get('/performance');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get performance report by subject
  Future<Map<String, dynamic>> getPerformanceBySubject(String subjectId) async {
    try {
      final response = await get('/performance/subject/$subjectId');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get performance summary
  Future<Map<String, dynamic>> getPerformanceSummary() async {
    try {
      final response = await get('/performance/summary');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

