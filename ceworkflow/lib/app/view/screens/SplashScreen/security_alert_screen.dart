import 'package:ceworkflow/app/security/AppSecurity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';

class SecurityAlertScreen extends ConsumerWidget {
  const SecurityAlertScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
        body: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color(0XFFF2F2F2),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 1.0,
                      offset: const Offset(0.0, 2.0)),
                ],
                borderRadius: const BorderRadius.all(
                  Radius.circular(200),
                ),
              ),
              height: 185,
              width: 185,
              child: Image(
                image: Svg(
                  'assets/images/login/red_exclamation.svg',
                ),
                width: 24,
                height: 20,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              'Security Alert',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w900,
                color: Colors.red,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            if (ref.watch(appSecurityController).isDebugged)
              Text(
                'Debug Mode Is On',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey,
                ),
              ),
            SizedBox(
              height: 15,
            ),
            if (ref.watch(appSecurityController).isEmulator)
              Text(
                'Using Emulator ',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey,
                ),
              ),
            SizedBox(
              height: 15,
            ),
            if (ref.watch(appSecurityController).isCompromised)
              Text(
                'Device Is Root',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey,
                ),
              ),
            SizedBox(
              height: 15,
            ),
            if (ref.watch(appSecurityController).isManualProxy)
              Text(
                'Proxy Is Enabled',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ],
    ));
  }
}
