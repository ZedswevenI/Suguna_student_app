import 'package:suguna_student_app/core/services/api_service.dart';

/// API Service for FIIS Module
class FiisApiService extends ApiService {
  /// Get FIIS data
  Future<Map<String, dynamic>> getFiisData() async {
    try {
      final response = await get('/fiis');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get FIIS details by ID
  Future<Map<String, dynamic>> getFiisById(String fiisId) async {
    try {
      final response = await get('/fiis/$fiisId');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

