import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:monitoring/api/api_endpoints.dart';
import 'package:monitoring/utils/app_shortcuts.dart';
import 'common_libs.dart';

void main() async {
  print("Starting Main");
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  // Keep native splash screen up until app is finished bootstrapping
  if (!kIsWeb) {
    FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  }
  setUrlStrategy(PathUrlStrategy());
  GoRouter.optionURLReflectsImperativeAPIs = true;

  // Start app
  registerSingletons();

  print("Current base url ----- ${ApiEndpoints.prodBaseUrl}");

  runApp(const MyApp());
  await appLogic.bootstrap();

  // Remove splash screen when bootstrap is complete
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routeInformationProvider: appRouter.routeInformationProvider,
      routeInformationParser: appRouter.routeInformationParser,
      debugShowCheckedModeBanner: false,
      routerDelegate: appRouter.routerDelegate,
      shortcuts: AppShortcuts.defaults,
      theme: ThemeData(
          scaffoldBackgroundColor: CustomColors.backgroundColor,
          fontFamily: $styles.text.body.fontFamily,
          useMaterial3: true),
      color: $styles.colors.black,
    );
  }
}

/// Global helpers for readability
AppStyle get $styles => AppScaffold.style;
