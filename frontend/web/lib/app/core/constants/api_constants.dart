import 'package:flutter_framework/app/config/flavors/src/config.dart';
import 'package:ops360/app/config/flavors/src/properties.dart';

class ApiConstants {
  static final _sharedInstance = ApiConstants._internal();

  ApiConstants._internal();

  static ApiConstants getInstance() {
    return _sharedInstance;
  }

  static String baseUrl = Flavor.I.getString(Keys.baseUrl) ?? 'https://ops360uat.hitachi-payments.com/';

  /// APIs ports
  // static const int port_3000 = 3000;

  //================API Endpoints================
  static String module = 'gateway/';
  static const String version = 'v1/';
  static const String versionV2 = 'v2/';
}
