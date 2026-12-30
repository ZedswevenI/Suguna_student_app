import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:managed_configurations/managed_configurations.dart';
import 'package:no_screenshot/no_screenshot.dart';
import 'package:suguna_student_app/core/routes/route_config.dart';
import 'package:suguna_student_app/core/services/auth_api_service.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';
import 'package:suguna_student_app/core/theme/app_theme.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await TeXRenderingServer.start();
  await GetStorage.init();
  final noScreenshot = NoScreenshot.instance;
  await noScreenshot.screenshotOff();
  ServiceLocator.setupServices();

  // Attempt MDM silent login before the app renders so the router sees the
  // correct auth state from the very first redirect evaluation.
  await _tryMdmSilentLogin();

  runApp(const MyApp());
}

/// Signs in the student this tablet belongs to. If the tablet was given to
/// another student, the previous one is signed out first, so nobody ever sees
/// or uses somebody else's account.
///
/// Read once at the start. Do not listen to
/// ManagedConfigurations().mangedConfigurationsStream: the plugin answers on a
/// background thread, which makes Flutter crash the app.
Future<void> _tryMdmSilentLogin() async {
  try {
    final config = await ManagedConfigurations().getManagedConfigurations;
    final studentId = config?['enrollmentNumber']?.toString();
    if (studentId == null || studentId.isEmpty) return;

    final authService = AuthApiService();
    final previous = authService.managedStudent;
    if (authService.isAuthenticated()) {
      if (previous == studentId) return;
      if (previous != null) await authService.logout();
    }

    final response = await authService.login(username: studentId);
    if (response['status'] == true) {
      await authService.rememberManagedStudent(studentId);
    }
  } catch (e) {
    debugPrint('MDM silent login failed: ${e.runtimeType}');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      routerDelegate: RouteConfig.router.routerDelegate,
      routeInformationParser: RouteConfig.router.routeInformationParser,
      routeInformationProvider: RouteConfig.router.routeInformationProvider,
    );
  }
}
