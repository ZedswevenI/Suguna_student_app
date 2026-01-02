import 'package:get_it/get_it.dart';
import 'package:suguna_student_app/core/services/api_service.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';
import 'package:suguna_student_app/core/services/profile_api_service.dart';
import 'package:suguna_student_app/core/services/timetable_api_service.dart';
import 'package:suguna_student_app/core/services/circulars_api_service.dart';
import 'package:suguna_student_app/core/services/attendance_api_service.dart';
import 'package:suguna_student_app/core/services/performance_api_service.dart';
import 'package:suguna_student_app/core/services/fiis_api_service.dart';
import 'package:suguna_student_app/core/services/support_api_service.dart';
import 'package:suguna_student_app/core/services/package_completion_api_service.dart';
import 'package:suguna_student_app/core/services/feedback_api_service.dart';

/// Service Locator for dependency injection
class ServiceLocator {
  static final GetIt _getIt = GetIt.instance;

  /// Initialize all services
  static void setupServices() {
    // Register API Services
    _getIt.registerLazySingleton<ApiService>(() => ApiService());
    _getIt.registerLazySingleton<AuthApiService>(() => AuthApiService());
    _getIt.registerLazySingleton<ProfileApiService>(() => ProfileApiService());
    _getIt.registerLazySingleton<TimetableApiService>(() => TimetableApiService());
    _getIt.registerLazySingleton<CircularsApiService>(() => CircularsApiService());
    _getIt.registerLazySingleton<AttendanceApiService>(() => AttendanceApiService());
    _getIt.registerLazySingleton<PerformanceApiService>(() => PerformanceApiService());
    _getIt.registerLazySingleton<FiisApiService>(() => FiisApiService());
    _getIt.registerLazySingleton<SupportApiService>(() => SupportApiService());
    _getIt.registerLazySingleton<PackageCompletionApiService>(() => PackageCompletionApiService());
    _getIt.registerLazySingleton<FeedbackApiService>(() => FeedbackApiService());
  }

  /// Get service instance
  static T get<T extends Object>() => _getIt<T>();

  /// Reset all services (useful for testing)
  static void reset() {
    _getIt.reset();
  }
}

