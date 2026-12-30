import 'package:get_storage/get_storage.dart';
import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Authentication
class AuthApiService extends ApiService {
  /// Login API
  ///
  final GetStorage _storage = GetStorage();
  static const String _tokenKey = 'auth_token';
  static const String _userDataKey = 'user_data';
  static const String _loginResponseKey = 'login_response';
  static const String _managedStudentKey = 'managed_student';

  /// The student the MDM signed in here, or null.
  String? get managedStudent => _storage.read<String>(_managedStudentKey);

  Future<void> rememberManagedStudent(String studentId) =>
      _storage.write(_managedStudentKey, studentId);

  Future<Map<String, dynamic>> login({
    required String username,
  }) async {
    try {
      final response = await post(
        '/student/login',
        body: {
          'regNo': username,
        },
      );
      final userData = response['data'] as Map<String, dynamic>;
      final token = userData['token'] as String?;

      // Store token, user data, and full login response
      await _storage.write(_tokenKey, token);
      await _storage.write(_userDataKey, userData);
      await _storage.write(_loginResponseKey, response);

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

  String? getToken() {
    return _storage.read<String>(_tokenKey);
  }

  Map<String, dynamic>? getUserData() {
    return _storage.read<Map<String, dynamic>>(_userDataKey);
  }

  Map<String, dynamic>? getLoginResponse() {
    return _storage.read<Map<String, dynamic>>(_loginResponseKey);
  }

  bool isAuthenticated() {
    return getUserData() != null;
  }

  String? get tenantId {
    final userData = getUserData();
    return userData?['tenantId'] as String?;
  }

  String? get admissionNo {
    final userData = getUserData();
    return userData?['admissionNo'] as String?;
  }

  Future<void> logout() async {
    await _storage.remove(_tokenKey);
    await _storage.remove(_userDataKey);
    await _storage.remove(_loginResponseKey);
    await _storage.remove(_managedStudentKey);
  }
}

