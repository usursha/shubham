import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiHeader{
  static Future<Map<String, String>> getHeader({bool isTestCaseRun = false}) async{

    String token = '';//await SharedPrefUtils.getString('token') ?? '';
    if(!isTestCaseRun)
    {
      token = await SharedPrefUtils.getString(CommonStrings.userToken) ?? '';
    }

    final Map<String, String> tokenData = {
      "Content-type": "application/json",
      'Accept': 'application/json',
      "Authorization": 'Bearer $token',
    };

    return tokenData;
  }

  static Future<Map<String, String>> getLoginHeader() async {
    final Map<String, String> login = {
      "Content-type": "application/json",
      "Access-Control-Allow-Origin": "*",
      'Accept': '*/*'
    };

    return login;
  }

}