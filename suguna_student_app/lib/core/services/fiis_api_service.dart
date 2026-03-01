import 'package:suguna_student_app/core/services/api_service.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';

/// API Service for FIIS Module
class FiisApiService extends ApiService {
  /// Get FIIS data

  AuthApiService authApiService = AuthApiService();
  Future<Map<String, dynamic>> getFiisData() async {
    try {
      final response = await post('/student/getmymaterials',body : {
        'tenantId' : authApiService.tenantId ,
        'studentNo' :  authApiService.admissionNo
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> listPtm() async {
    try {
      final response = await post('/ims/ptm/list?list=full&studentId=${authApiService.getUserData()?['studentId']}&admissionNo=${authApiService.admissionNo}',body : {
        'tenantId' : authApiService.tenantId
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> downloadQuestionImage(String url) async {
    return await post(
      '/assignment/question/image/download',
      body: {
        "url": url,
      },
    );
  }

  Future<dynamic> submitParentFeedback(var map) async {

  }
}

