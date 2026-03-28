// ignore_for_file: join_return_with_assignment

import 'package:flutter/material.dart';

enum Flavor { DEV, UAT, PRODUCTION }

class FlavorValues {
  FlavorValues({required this.baseUrl});
  final String baseUrl;
  //Add other flavor specific values, e.g database name
}

class FlavorConfig {
  final Flavor flavor;
  final String name;
  final Color color;
  String appVersion;
  final FlavorValues values;
  static FlavorConfig? _instance;

  factory FlavorConfig(
      {required Flavor flavor,
      required String appVersion,
      Color color = Colors.blue,
      required FlavorValues values}) {
    _instance ??= FlavorConfig._internal(flavor,
        StringUtils.enumName(flavor.toString()), color, values, appVersion);
    return _instance!;
  }

  FlavorConfig._internal(
      this.flavor, this.name, this.color, this.values, this.appVersion);
  static FlavorConfig get instance {
    return _instance!;
  }

  static bool isProduction() => _instance!.flavor == Flavor.PRODUCTION;
  static bool isDevelopment() => _instance!.flavor == Flavor.DEV;
  static bool isUAT() => _instance!.flavor == Flavor.UAT;
}

class StringUtils {
  static String enumName(String enumToString) {
    List<String> paths = enumToString.split(".");
    return paths[paths.length - 1];
  }
}
