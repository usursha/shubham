import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api_calls.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String authToken = prefs.getString(UserDetails.accessToken) ?? "";
    //print('accessToken $authToken');
// Add authentication header
    options.headers['Authorization'] = 'Bearer $authToken';
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    super.onResponse(response, handler); // Call super method first

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    //print('refreshAuthToken >>>>>>>>>>>>>>>>> ${prefs.getString(UserDetails.refreshToken) ?? ""}');
    //log('AuthInterceptor response $response');
    switch (response.statusCode) {
      case 401:

        ///TODO(Method Call for api):'Need to add refreshTokenData'
        final refreshTokenData = await LoginCall.refreshAuthTokenApiCall(
          refreshToken: prefs.getString(UserDetails.refreshToken) ?? "",
        );

        final loginDataTemp = jsonDecode(refreshTokenData ?? '');
        String accessToken = loginDataTemp['accessToken'].toString();
        String refreshToken = loginDataTemp['refreshToken'].toString();
        prefs.setString(UserDetails.accessToken, accessToken);
        prefs.setString(UserDetails.refreshToken, refreshToken);
        log('refresh Token Is : $refreshTokenData');
        break;
    }
    //handler.next(response); // Then call handler.next
  }
}
