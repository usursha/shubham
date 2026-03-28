import 'package:flutter/material.dart';
import 'package:ops360/bootstrap.dart';
import 'app/config/flavors/flavor.dart';
import 'app/core/boot_up/injection_container.dart';

void main() {
  Flavor.create(
    Environment.uat,
    name: 'UAT',
    properties: {
      Keys.baseUrl: 'https://ops360uat.hitachi-payments.com/ops/gateway/',
      'CmBaseUrl': 'https://ops360uat.hitachi-payments.com/ops/gateway/',
    },
  );

  setUpLocator();
  WidgetsFlutterBinding.ensureInitialized();
  bootstrap();
}
