import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:no_screenshot/no_screenshot.dart';
import 'package:suguna_student_app/core/routes/route_config.dart';
import 'package:suguna_student_app/core/services/service_locator.dart';
import 'package:suguna_student_app/core/theme/app_theme.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  // Initialize services
  await TeXRenderingServer.start();
  await GetStorage.init();
  final noScreenshot = NoScreenshot.instance;
  await noScreenshot.screenshotOff();
  ServiceLocator.setupServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Using GetMaterialApp for GetX state management
    // go_router is integrated via RouteConfig
    return GetMaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.lightTheme,
      themeMode: ThemeMode.system,
      routerDelegate: RouteConfig.router.routerDelegate,
      routeInformationParser: RouteConfig.router.routeInformationParser,
      routeInformationProvider: RouteConfig.router.routeInformationProvider,
    );
  }
}
