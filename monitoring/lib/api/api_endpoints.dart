import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

class ApiEndpoints {
  ApiEndpoints._internal();

  static const authBaseUrl =
      'https://ops360monitor.hitachi-payments.com/oauth/v1/';

  static const devBaseUrl = 'https://ops360monitor.hitachi-payments.com/api/';
  static String prodBaseUrl = web.window.location.href;

  static String get baseUrl => kDebugMode ? devBaseUrl : devBaseUrl;

  static String loginURL = '${authBaseUrl}oauth/cm-login';
  static String logoutURL = '${authBaseUrl}oauth/logout';

  static String allController = '${baseUrl}monitor/allcontroller';
  static String controllerList = '${baseUrl}monitor/controllerlist';
  static String controllerDetails = '${baseUrl}monitor/controller/details';
  static String openTicketProcess = '${baseUrl}monitor/open-ticket-process';
  static String loginDetails = '${baseUrl}session/all-count';
  static String userLoginDetails = '${baseUrl}session/user-data';
  static String loginHistory = '${baseUrl}session/login-history';
}
