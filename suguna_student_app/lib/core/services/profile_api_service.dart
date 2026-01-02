import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Profile Module
class ProfileApiService extends ApiService {
  /// Get user profile
  Future<Map<String, dynamic>> getProfile() async {
    try {
      final response = await get('/profile');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Update user profile
  Future<Map<String, dynamic>> updateProfile({
    required Map<String, dynamic> profileData,
  }) async {
    try {
      final response = await put(
        '/profile',
        body: profileData,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

