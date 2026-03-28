import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  setUpLocator();
  FlavorConfig(
      flavor: Flavor.UAT,
      color: Colors.deepPurpleAccent,
      appVersion: "v1.0.51",
      values: FlavorValues(
          baseUrl: "https://ops360uat.hitachi-payments.com/ops/gateway"));
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  bootstrap();
}
