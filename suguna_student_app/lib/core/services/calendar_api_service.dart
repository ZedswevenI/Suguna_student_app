import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

class CalendarApiService extends ApiService {

  AuthApiService authApiService = AuthApiService();


  Future<Map<String, dynamic>> getActivityList() async {
    try {
      final response = await post('/institue/activity/list/student?list=full',body: {
        'tenantId' : authApiService.tenantId,
        'studentNo' : authApiService.admissionNo
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
