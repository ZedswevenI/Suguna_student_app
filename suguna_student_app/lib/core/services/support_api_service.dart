import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

/// API Service for Support Module
class SupportApiService extends ApiService {
  /// Create support ticket
  AuthApiService authApiService = AuthApiService();

  Future<Map<String, dynamic>> createTicket({
    required String area,
    required String subject,
    required String details,
    required String securityCode,
  }) async {
    try {
      final response = await post(
        '/institue/support/create',
        body: {
          'area': area,
          'issueSubject': subject,
          'issueDetails': details,
          'tenantId': authApiService.tenantId,
          'priority':"HIGH",
          'studentNo' : authApiService.admissionNo
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get all support tickets
  Future<Map<String, dynamic>> getTickets() async {
    try {
      final response = await post('/institue/support/list/student?list=full&studentNo=${authApiService.admissionNo}',body: {
        'tenantId' : authApiService.tenantId
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get ticket by ID
  Future<Map<String, dynamic>> getTicketById(String ticketId) async {
    try {
      final response = await get('/support/tickets/$ticketId');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Update ticket status
  Future<Map<String, dynamic>> updateTicketStatus({
    required String ticketId,
    required String status,
  }) async {
    try {
      final response = await put(
        '/support/tickets/$ticketId/status',
        body: {'status': status},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get security code image (for CAPTCHA)
  Future<Map<String, dynamic>> getSecurityCode() async {
    try {
      final response = await get('/support/security-code');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Reopen support ticket
  Future<Map<String, dynamic>> reopenTicket({
    required String ticketId,
    required String reason,
  }) async {
    try {
      final response = await post(
        '/institue/support/reopen',
        body: {
          'entiId': authApiService.tenantId,
          'ticketId': ticketId,
          'studentNo': authApiService.admissionNo,
          'reason': reason,
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

