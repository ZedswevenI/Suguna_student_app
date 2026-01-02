import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for Support Module
class SupportApiService extends ApiService {
  /// Create support ticket
  Future<Map<String, dynamic>> createTicket({
    required String area,
    required String subject,
    required String details,
    required String securityCode,
  }) async {
    try {
      final response = await post(
        '/support/tickets',
        body: {
          'area': area,
          'subject': subject,
          'details': details,
          'security_code': securityCode,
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
      final response = await get('/support/tickets');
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
}

