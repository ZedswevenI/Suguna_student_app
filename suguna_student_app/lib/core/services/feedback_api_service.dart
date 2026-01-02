import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Feedback Module
class FeedbackApiService extends ApiService {
  /// Submit feedback
  Future<Map<String, dynamic>> submitFeedback({
    required String feedback,
    required double rating,
  }) async {
    try {
      final response = await post(
        '/feedback',
        body: {
          'feedback': feedback,
          'rating': rating,
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get all feedbacks
  Future<Map<String, dynamic>> getFeedbacks() async {
    try {
      final response = await get('/feedback');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get feedback by ID
  Future<Map<String, dynamic>> getFeedbackById(String feedbackId) async {
    try {
      final response = await get('/feedback/$feedbackId');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Update feedback
  Future<Map<String, dynamic>> updateFeedback({
    required String feedbackId,
    required String feedback,
    required double rating,
  }) async {
    try {
      final response = await put(
        '/feedback/$feedbackId',
        body: {
          'feedback': feedback,
          'rating': rating,
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Delete feedback
  Future<Map<String, dynamic>> deleteFeedback(String feedbackId) async {
    try {
      final response = await delete('/feedback/$feedbackId');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

