import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  setUpLocator();
  FlavorConfig(
      flavor: Flavor.PRODUCTION,
      color: Colors.deepPurpleAccent,
      values:
          FlavorValues(baseUrl: "https://ops360.hitachi-payments.com/gateway"),
      appVersion: "v1.5.4");
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  bootstrap();
}
