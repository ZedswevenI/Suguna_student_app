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

  Future<Map<String, dynamic>> getBookmarks() async {
    try {
      final response = await post('/assignment/question/bookmark/list?studentId=${authApiService.getUserData()?['studentId']}',body: {
        'entiId' : authApiService.tenantId ,
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }


  Future<Map<String, dynamic>> removeBookmark(String bookmarkId) async {
    try {
      final response = await post('/assignment/question/bookmark/remove',body: {
        'entiId' : authApiService.tenantId,
        'bookmarkId' :bookmarkId
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

