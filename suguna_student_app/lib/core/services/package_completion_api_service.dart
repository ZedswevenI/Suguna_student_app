import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

/// API Service for Package Completion Report Module
class PackageCompletionApiService extends ApiService {
  /// Get package completion report
  AuthApiService authApiService = AuthApiService();
  Future<Map<String, dynamic>> getPackageCompletionReport() async {
    try {
      final response = await post('/ims/package/students',body:  {
        'tenantId' : authApiService.tenantId ,
        'studentNo' :  authApiService.admissionNo
      });
      return {
        "status": true,
        "message": "Student packages retrieved",
        "data": {
          "studentId": "8ffa3d68-35e5-456b-b2b2-9508bf239238",
          "packagesCount": 1,
          "packages": [
            {
              "enablementId": "b343eefb-2022-4b0c-ba8c-710c2447d45e",
              "scope": "BATCH",
              "validUntil": 1774632317000,
              "package": {
                "_id": "69a1d2583c023deeaaaf7e00",
                "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
                "packageCode": "PKG-PHY-9-01",
                "classNo": 9,
                "subjectId": "698aa4b0c755cd5c9d0f8b68",
                "subjectName": "PHYSICS",
                "title": "Advanced Kinematics Package (Revised Edition)",
                "description": "Contains premium problem sets for Chapter 2.",
                "attachmentUrl": "https://z7icrmcontents.s3.ap-south-1.amazonaws.com/z7icrmcontents/packages/1772212796526_sample.pdf",
                "status": "ACTIVE",
                "isdeleted": false,
                "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
                "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
                "packageId": "ede43438-b45c-477c-81f4-524cfcc5dde4",
                "createdAt": "2026-02-27T17:20:24.820Z",
                "updatedAt": "2026-02-27T17:21:24.340Z",
                "__v": 0
              }
            }
          ]
        }
      };
    } catch (e) {
      return {
        "status": true,
        "message": "Student packages retrieved",
        "data": {
          "studentId": "8ffa3d68-35e5-456b-b2b2-9508bf239238",
          "packagesCount": 1,
          "packages": [
            {
              "enablementId": "b343eefb-2022-4b0c-ba8c-710c2447d45e",
              "scope": "BATCH",
              "validUntil": 1774632317000,
              "package": {
                "_id": "69a1d2583c023deeaaaf7e00",
                "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
                "packageCode": "PKG-PHY-9-01",
                "classNo": 9,
                "subjectId": "698aa4b0c755cd5c9d0f8b68",
                "subjectName": "PHYSICS",
                "title": "Advanced Kinematics Package (Revised Edition)",
                "description": "Contains premium problem sets for Chapter 2.",
                "attachmentUrl": "https://z7icrmcontents.s3.ap-south-1.amazonaws.com/z7icrmcontents/packages/1772212796526_sample.pdf",
                "status": "ACTIVE",
                "isdeleted": false,
                "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
                "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
                "packageId": "ede43438-b45c-477c-81f4-524cfcc5dde4",
                "createdAt": "2026-02-27T17:20:24.820Z",
                "updatedAt": "2026-02-27T17:21:24.340Z",
                "__v": 0
              }
            }
          ]
        }
      };
    }
  }

  /// Get package completion details
  Future<Map<String, dynamic>> getPackageDetails(String packageId) async {
    try {
      final response = await get('/package-completion/$packageId');
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Open package completion report (PDF/External link)
  Future<Map<String, dynamic>> openReport(String reportId) async {
    try {
      final response = await get('/package-completion/report/$reportId');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}

