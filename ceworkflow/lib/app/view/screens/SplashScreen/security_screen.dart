import 'package:ceworkflow/app/feature/auth_screen/presentation/pages/auth_screen.dart';
import 'package:ceworkflow/app/security/AppSecurity.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/security_alert_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecurityScreen extends ConsumerWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var networkStatus = ref.watch(appSecurityController).state;
    if (kDebugMode) {
      networkStatus = SecurityStatus.secured;
    }
    switch (networkStatus) {
      case SecurityStatus.secured:
        return AuthScreen(); // CheckNetworkConnectionScreen
      case SecurityStatus.notSecured:
        return SecurityAlertScreen();
      case SecurityStatus.unknown:
      default:
        return AuthScreen();
    }

    // return ref.watch(appSecurityController).isSecured
    //     ? AuthScreen()
    //     : Container(
    //         child: SecurityAlertScreen(),
    //       );
  }
}
