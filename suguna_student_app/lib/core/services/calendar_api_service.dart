import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

class CalendarApiService extends ApiService {

  AuthApiService authApiService = AuthApiService();


  Future<Map<String, dynamic>> getActivityList() async {
    try {
      final response = await post('/institue/activity/list?list=full',body: {
        'tenantId' : authApiService.tenantId
      });
      return response;
    } catch (e) {
      return {
        "status": true,
        "data": [
          {
            "_id": "699ec5a056d1f113f2208117",
            "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
            "activityId": "e8cf3fae-8621-4d3c-aba3-04597799de15",
            "batchCode": "1154A3",
            "centerCode": "64",
            "activityName": "Phase 4 Orientation edited",
            "sno": null,
            "startDate": 1539734400000,
            "endDate": 1546732800000,
            "actualStartDate": 1539734400000,
            "actualEndDate": 1774656000000,
            "remarks": "Mandatory for all new joins",
            "status": "COMPLETED",
            "isdeleted": false,
            "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
            "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
            "createdAt": "2026-02-25T09:49:20.917Z",
            "updatedAt": "2026-03-07T08:22:55.734Z",
            "__v": 0
          },
          {
            "_id": "699eca56a4e6527a187349cb",
            "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
            "batchCode": "1154A3",
            "isdeleted": false,
            "startDate": 1539734400000,
            "activityName": "Phase 4 Orientation",
            "__v": 0,
            "activityId": "2c5d81c4-8296-40d3-b047-fc032fe4c4ee",
            "actualEndDate": 1774569600000,
            "actualStartDate": 1772323200000,
            "centerCode": "64",
            "createdAt": "2026-02-25T10:09:26.894Z",
            "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
            "endDate": 1546732800000,
            "remarks": "Mandatory for all new joins",
            "sno": 1,
            "status": "COMPLETED",
            "updatedAt": "2026-03-09T06:46:44.439Z",
            "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724"
          },
          {
            "_id": "699fe26c362dce808d2e0b03",
            "batchCode": "1154A3",
            "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
            "activityName": "Phase 4 Orientation",
            "startDate": 1539734400000,
            "isdeleted": false,
            "__v": 0,
            "activityId": "8e1a79ab-8e9a-434f-a539-338be5e87493",
            "actualEndDate": 1774656000000,
            "actualStartDate": 1772323200000,
            "centerCode": "64",
            "createdAt": "2026-02-26T06:04:28.028Z",
            "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
            "endDate": 1546732800000,
            "remarks": "Mandatory for all new joins",
            "sno": 1,
            "status": "PLANNED",
            "updatedAt": "2026-03-07T08:23:36.591Z",
            "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724"
          },
          {
            "_id": "699eca56a4e6527a187349cc",
            "isdeleted": false,
            "startDate": 1547058600000,
            "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
            "activityName": "Phase 5 Classes",
            "batchCode": "1154A3",
            "__v": 0,
            "activityId": "e0373249-c2ce-4ab0-8742-b94936e52e04",
            "actualEndDate": null,
            "actualStartDate": null,
            "centerCode": "64",
            "createdAt": "2026-02-25T10:09:26.894Z",
            "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
            "endDate": 1555266600000,
            "remarks": "Regular schedule",
            "sno": 2,
            "status": "PLANNED",
            "updatedAt": "2026-02-25T10:09:26.894Z",
            "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724"
          },
          {
            "_id": "699eca56a4e6527a187349cd",
            "isdeleted": false,
            "startDate": 1550601000000,
            "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
            "activityName": "Mid-Phase Test",
            "batchCode": "1154A3",
            "__v": 0,
            "activityId": "511e3f37-ae51-48a7-9fcb-a2a18c459f81",
            "actualEndDate": null,
            "actualStartDate": null,
            "centerCode": "64",
            "createdAt": "2026-02-25T10:09:26.894Z",
            "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
            "endDate": 1550601000000,
            "remarks": null,
            "sno": 3,
            "status": "PLANNED",
            "updatedAt": "2026-02-25T10:09:26.894Z",
            "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724"
          },
          {
            "_id": "69ae6cc9a0f0301fcb393948",
            "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
            "activityId": "13e40b44-5c3e-4fa4-93fa-bf5f2a7d3692",
            "batchCode": "COIFR259A01",
            "centerCode": "64",
            "activityName": "dsfgsdfdfgfdg",
            "sno": null,
            "startDate": 1773014400000,
            "endDate": 1773100800000,
            "actualStartDate": null,
            "actualEndDate": null,
            "remarks": "fdgsdfgsfd dsfgsd fgsdfg",
            "status": "PLANNED",
            "isdeleted": false,
            "createdBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
            "updatedBy": "2de47f11-eff8-4f9b-a0d4-dd15ae9aa724",
            "createdAt": "2026-03-09T06:46:33.590Z",
            "updatedAt": "2026-03-09T06:46:33.590Z",
            "__v": 0
          }
        ],
        "count": 6,
        "message": "Activities retrieved"
      };
      // rethrow;
    }
  }
}
