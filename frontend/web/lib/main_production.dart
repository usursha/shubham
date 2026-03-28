import 'package:flutter/material.dart';
import 'package:ops360/bootstrap.dart';
import 'app/config/flavors/flavor.dart';
import 'app/core/boot_up/injection_container.dart';

void main() {
  Flavor.create(
    Environment.production,
    name: 'Production',
    properties: {
      Keys.baseUrl: 'https://ops360.hitachi-payments.com/gateway/',
      'CmBaseUrl': 'https://ops360.hitachi-payments.com/gateway/',
    },
  );

  setUpLocator();
  WidgetsFlutterBinding.ensureInitialized();
  bootstrap();
}
