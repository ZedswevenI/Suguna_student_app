import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:suguna_student_app/core/services/api_service.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';

/// API Service for FIIS Module
class FiisApiService extends ApiService {
  /// Get FIIS data

  AuthApiService authApiService = AuthApiService();
  Future<Map<String, dynamic>> getFiisData(String subjectId) async {
    try {
      final response = await post('/student/getmymaterials',body : {
        'tenantId' : authApiService.tenantId ,
        'studentNo' :  authApiService.admissionNo,
        'subjectId': subjectId
      });
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getFiisSubjects() async {
    return await post(
      '/student/getmymaterials/report',
      body: {
        'tenantId': authApiService.tenantId,
        'studentNo': authApiService.admissionNo,
      },
    );
  }

  Future<Map<String, dynamic>> listPtm() async {
    try {
      final response = await post('/ims/ptm/liststudents?list=full&studentId=${authApiService.getUserData()?['studentId']}&admissionNo=${authApiService.admissionNo}',body : {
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

  Future<Uint8List> downloadImageBytes(String url) async {
    final response = await Dio().get<List<int>>(
      url,
      options: Options(responseType: ResponseType.bytes),
    );
    return Uint8List.fromList(response.data!);
  }

  Future<dynamic> submitPrePtmFeedback(Map<String, dynamic> body) async {
    return await post(
      '/ims/ptm/preptm/submit',
      body: {
        ...body,
        'tenantId': authApiService.tenantId,
      },
    );
  }

  Future<dynamic> submitPostPtmFeedback(Map<String, dynamic> body) async {
    return await post(
      '/ims/ptm/postptm/submit',
      body: {
        ...body,
        'tenantId': authApiService.tenantId,
      },
    );
  }
}

