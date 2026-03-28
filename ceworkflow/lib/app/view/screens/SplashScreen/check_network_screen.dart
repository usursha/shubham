import 'package:ceworkflow/app/feature/auth_screen/presentation/pages/auth_screen.dart';
import 'package:ceworkflow/app/view/screens/Network_Connectivity/connectivity_aware_widget.dart';
import 'package:ceworkflow/app/view/shared/loading_widget.dart';
import 'package:flutter/material.dart';

class CheckNetworkConnectionScreen extends StatelessWidget {
  const CheckNetworkConnectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ConnectivityAwareWidget(
        connectedWidget: AuthScreen(), // Replace with your home screen
        disconnectedWidget: LoadingWidget());
  }
}
