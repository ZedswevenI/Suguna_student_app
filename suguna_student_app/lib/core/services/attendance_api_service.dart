import 'package:suguna_student_app/core/services/api_service.dart';

import 'auth_api_service.dart';

/// API Service for Attendance Module
class AttendanceApiService extends ApiService {
  AuthApiService authApiService = AuthApiService();
  Future<Map<String, dynamic>> getAttendance({
    String? date,
  }) async {
    try {
      final response = await post(
        '/student/getattendance',
        body: {
          "tenantId": authApiService.tenantId,
          "studentNo": authApiService.admissionNo,
          "date": date
        },
          // {
          //   "tenantId": "2b94c137-3397-426a-b563-58f378a06142",
          //   "studentNo": "9063642600002",
          //   "date": 1773273600000
          // }
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get attendance summary
  Future<Map<String, dynamic>> getAttendanceSummary() async {
    try {
      final academicYear = getAcademicYearDates();

      final response = await post(
        '/student/getattendance/report',
        body: {
          "tenantId": authApiService.tenantId,
          "studentNo": authApiService.admissionNo,
          "fromDate": academicYear["fromDate"],
          "toDate": academicYear["toDate"],
        },
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  /// Get attendance by date
  Future<Map<String, dynamic>> getAttendanceByDate(String date) async {
    try {
      final response = await get(
        '/attendance',
        queryParameters: {'date': date},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Map<String, int> getAcademicYearDates() {
    final now = DateTime.now();

    late DateTime start;
    late DateTime end;

    if (now.month >= 6) {
      // June → Dec (current academic year)
      start = DateTime(now.year, 6, 1);
      end = DateTime(now.year + 1, 5, 31, 23, 59, 59);
    } else {
      // Jan → May (previous academic year start)
      start = DateTime(now.year - 1, 6, 1);
      end = DateTime(now.year, 5, 31, 23, 59, 59);
    }

    return {
      "fromDate": start.millisecondsSinceEpoch,
      "toDate": end.millisecondsSinceEpoch,
    };
  }
}

