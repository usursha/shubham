import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Utils/Constants/constants.dart';

class ApiHeader {
  static Future<Map<String, String>> getHeader() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    String token = prefs.getString(UserDetails.accessToken) ?? "";

    final Map<String, String> tokenData = {
      "Content-type": "application/json",
      'Accept': 'application/json',
      "Authorization": 'Bearer $token',
    };

    return tokenData;
  }

  static Future<Map<String, String>> getLoginHeader() async {
    final Map<String, String> login = {"Content-type": "application/json", "Access-Control-Allow-Origin": "*", 'Accept': '*/*'};

    return login;
  }

  static Future<Map<String, String>> getTokenHeader() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    String token = prefs.getString(UserDetails.accessToken) ?? "";

    final Map<String, String> tokenHeader = {
      'Authorization': 'Bearer $token',
    };
    return tokenHeader;
  }
}
