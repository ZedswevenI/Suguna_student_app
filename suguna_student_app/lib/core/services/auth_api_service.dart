import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Authentication
class AuthApiService extends ApiService {
  /// Login API
  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await post(
        '/auth/login',
        body: {
          'username': username,
          'password': password,
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Logout API
  Future<Map<String, dynamic>> logout() async {
    try {
      final response = await post('/auth/logout');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Refresh Token API
  Future<Map<String, dynamic>> refreshToken(String refreshToken) async {
    try {
      final response = await post(
        '/auth/refresh',
        body: {'refresh_token': refreshToken},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

