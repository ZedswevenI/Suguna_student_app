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
      return {
        "status": true,
        "message": "Study materials retrieved successfully",
        "data": {
          "studentId": "fb6e3109-d8b3-463d-b3fb-3f3be28a31c2",
          "materialsCount": 1,
          "materials": [
            {
              "_id": "699ee4c3870fdf92324458f0",
              "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
              "materialId": "59fa9915-f50f-4a1d-85b8-fe03d05ed4eb",
              "title": "New file",
              "description": "file uploadtest",
              "attachmentUrl": [
                {
                  "url": "https://z7icrmcontents.s3.ap-south-1.amazonaws.com/z7icrmcontents/library/1772021699039_assignment.pdf",
                  "_id": "699ef448870fdf9232445a3a"
                }
              ],
              "classNo": 10,
              "subjectId": {
                "_id": "698aa4cec755cd5c9d0f8b70",
                "subjectCode": "CHE",
                "subjectName": "CHEMISTRY"
              },
              "topicId": "7abecf2d-ab89-4b5f-8404-80b7b616bca8",
              "subTopicId": "",
              "batchIds": [
                "1154A3"
              ],
              "studentIds": [],
              "availableFrom": 1771804800000,
              "availableUntil": 1772064000000,
              "status": "Active",
              "isdeleted": false,
              "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
              "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
              "createdAt": "2026-02-25T12:02:11.330Z",
              "updatedAt": "2026-02-25T12:02:11.330Z",
              "__v": 0
            }
          ]
        }
      };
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
}

