import 'package:ops360/app/config/flavors/src/config.dart';
import 'package:ops360/app/config/flavors/src/properties.dart';

class ApiEndPoints {
  ApiEndPoints._internal();

  static String baseUrl = Flavor.I.getString(Keys.baseUrl) ?? 'https://ops360uat.hitachi-payments.com/';

  static String signIn = "${baseUrl}oauth/login";
  static const String verifyUser = "";
// static const String signIn = "https://f604bcc2-e1f4-4cfd-b6ef-e7751732a286.mock.pstmn.io/login";
}
