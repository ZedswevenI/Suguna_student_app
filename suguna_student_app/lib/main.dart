import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:managed_configurations/managed_configurations.dart';
import 'package:no_screenshot/no_screenshot.dart';
import 'package:suguna_student_app/core/routes/app_routes.dart';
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

/// Reads MDM config and silently logs in if enrollmentNumber is configured and
/// the user is not already authenticated.
Future<void> _tryMdmSilentLogin() async {
  try {
    final managedConfig = ManagedConfigurations();
    final config = await managedConfig.getManagedConfigurations;
    print("Confird ${config}");
    if (config == null || !config.containsKey('enrollmentNumber')) return;

    final studentId = config['enrollmentNumber']?.toString();
    if (studentId == null || studentId.isEmpty) return;

    final authService = AuthApiService();
    if (authService.isAuthenticated()) return;

    await authService.login(username: studentId);
  } catch (e) {
    debugPrint('MDM silent login failed: $e');
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _managedConfig = ManagedConfigurations();
  final _authApiService = AuthApiService();

  @override
  void initState() {
    super.initState();
    // Listen for live MDM updates (e.g. admin changes enrollmentNumber remotely)
    _managedConfig.mangedConfigurationsStream.listen((config) {
      if (config != null) _handleMdmLiveUpdate(config);
    });
  }

  Future<void> _handleMdmLiveUpdate(Map<String, dynamic> config) async {
    final studentId = config['enrollmentNumber']?.toString();
    if (studentId == null || studentId.isEmpty) return;
    if (_authApiService.isAuthenticated()) return;

    try {
      final response = await _authApiService.login(username: studentId);
      if (response['status'] == true) {
        RouteConfig.router.go(AppRoutes.home);
      }
    } catch (e) {
      debugPrint('MDM live update login failed: $e');
    }
  }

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
