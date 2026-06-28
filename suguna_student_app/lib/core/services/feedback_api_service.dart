import 'package:suguna_student_app/core/services/api_service.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';

/// API Service for Feedback Module
class FeedbackApiService extends ApiService {
  final AuthApiService _authApiService = AuthApiService();

  /// Get active feedback forms for student
  Future<Map<String, dynamic>> getActiveFeedback({
    required String entiId,
    required String studentId,
    required String batchCode,
  }) async {
    try {
      final response = await post(
        '/feedback/student/active',
        body: {
          'entiId': entiId,
          'studentId': studentId,
          'batchCode': batchCode,
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Submit student feedback
  Future<Map<String, dynamic>> submitStudentFeedback({
    required String entiId,
    required String studentId,
    required String admissionNo,
    required String formId,
    required String batchCode,
    String? staffId,
    String? remarks,
    required List<Map<String, dynamic>> answers,
  }) async {
    try {
      final response = await post(
        '/feedback/student/submit',
        body: {
          'entiId': entiId,
          'studentId': studentId,
          'admissionNo': admissionNo,
          'formId': formId,
          'batchCode': batchCode,
          if (staffId != null) 'staffId': staffId,
          if (remarks != null && remarks.isNotEmpty) 'remarks': remarks,
          'answers': answers,
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

