import 'package:suguna_student_app/core/services/api_service.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';

/// API Service for Profile Module
class ProfileApiService extends ApiService {

  AuthApiService authApiService = AuthApiService();
  /// Get user profile
  Future<Map<String, dynamic>> getProfile() async {
    try {
      final response = await post('/student/getmyprofile',body: {
        'tenantId' : authApiService.tenantId ,
         'studentNo' :  authApiService.admissionNo
      });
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

