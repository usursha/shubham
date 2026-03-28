import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/main.dart';
import 'package:ops360/bootstrap.dart';
import 'app/config/flavors/flavor.dart';
import 'app/core/boot_up/injection_container.dart';

void main() {
  Flavor.create(
    Environment.dev,
    name: 'Dev',
    properties: {
      Keys.baseUrl: 'https://ops360dev.hitachi-payments.com/ops/gateway/',
      'CmBaseUrl': 'https://ops360dev.hitachi-payments.com/ops/gateway/',
    },
  );
  // Bloc.observer = MyBlocObserver();

  setUpLocator();
  WidgetsFlutterBinding.ensureInitialized();

  //runApp( MyApp());
  bootstrap();
  // bootstrap(MyApp.new);
}
