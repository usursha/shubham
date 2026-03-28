import 'package:ceworkflow/app/feature/auth_screen/presentation/pages/auth_screen.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/security_screen.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecurityOnScreen extends ConsumerWidget {
  const SecurityOnScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.read(bottomNavigationBarViewModelProvider).selectedIndex = 0;
    ref.read(homeScreenController).controllerTabHome = 0;

    return ref.watch(appInitController).onSecurity ? SecurityScreen() : AuthScreen(); //CheckNetworkConnectionScreen

    // return AuthScreen(); //CheckNetworkConnectionScreen
  }
}
