import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

/// API Service for Circulars Module
class CircularsApiService extends ApiService {
  /// Get all circulars
  AuthApiService authApiService = AuthApiService();

  Future<Map<String, dynamic>> getCirculars() async {
    try {
      final response = await post('/institue/circular/list/student',body : {
        'tenantId' : authApiService.tenantId ,
        'studentNo' :  authApiService.admissionNo
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Mark circular as read
  Future<Map<String, dynamic>> markAsRead(String circularId) async {
    try {
      final response = await post('/institue/circular/markasread',body: {
        'tenantId' : authApiService.tenantId ,
        'studentNo' :  authApiService.admissionNo,
        'circularId' : circularId
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Mark circular as unread
  Future<Map<String, dynamic>> markAsUnread(String circularId) async {
    try {
      final response = await delete('/circulars/$circularId/read');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get circular read status
  Future<Map<String, dynamic>> getReadStatus(String circularId) async {
    try {
      final response = await get('/circulars/$circularId/read-status');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
