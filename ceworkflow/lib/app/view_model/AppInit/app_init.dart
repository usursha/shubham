import 'dart:async';
import 'dart:developer';

import 'package:ceworkflow/app/data/enums/version_status_enum.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/security/Screenshots.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/loginController.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/app_config_response_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppInit extends ChangeNotifier {
  bool? isloggedIn = false;
  bool? isFirstTime = true;

// turn all security ON make True or to OFF all Security make False
  bool onSecurity = true;

  Timer? _sessionTimer;

  bool isLatestAppVersion = true;

  String version = "";
  AppConfigResponseModel? appConfigResponseModel;

  Future<VersionStatusEnum> init(widgetRef) async {
    //  // Start session timeout timer
    // startSessionTimeout();


    version = await getVersion();

    appConfigResponseModel = await widgetRef.read(loginController).getAppVersion();
    if(appConfigResponseModel != null)
    {
      if (appConfigResponseModel!.responseCode == 200) {
        if(appConfigResponseModel!.data.version == version)
        {
          isLatestAppVersion = true;
          notifyListeners();
          return VersionStatusEnum.success;
        }else{
          isLatestAppVersion = false;
          notifyListeners();
          return VersionStatusEnum.error;
        }
      }

    }else{
      isLatestAppVersion = false;
      notifyListeners();
      return VersionStatusEnum.error;
    }

    isloggedIn = await SharedPrefUtils.getBool('login') ?? false;
    isFirstTime = await SharedPrefUtils.getBool('first') ?? true;


    // if (isloggedIn!) ref.watch(homeScreenController).getHomeScreen(ref);

    if (isloggedIn!) {
      widgetRef.read(languageProvider).getallScreenLanguages();
      // widgetRef.read(profileController).getProfileImage();
    }

    notifyListeners();

    return VersionStatusEnum.success;
  }

  Future<String> getVersion() async {
    final finalPackageInfo = await PackageInfo.fromPlatform();
    return finalPackageInfo.version;
  }

  void startSessionTimeout() {
    const int sessionTimeoutInMinutes = 15;
    const Duration timeoutDuration = Duration(minutes: sessionTimeoutInMinutes);

    _sessionTimer = Timer(timeoutDuration, () {
      // Session timeout reached, log the user out
      logoutUser();
    });
  }

  void resetSessionTimeout() {
    _sessionTimer?.cancel();
    startSessionTimeout();
  }

  Future<void> logoutUser() async {
    // Perform user logout actions here, such as clearing session data
    // Redirect to the login page or display a session timeout message

    try {
      isloggedIn = false;
      Screenshots.disable();
      SharedPrefUtils.saveBool('login', false);
      SharedPrefUtils.saveString('token', '');
      SharedPrefUtils.saveString('refreshToken', '');

      SharedPrefUtils.saveString('userId', '');
      SharedPrefUtils.saveString('email', '');
      SharedPrefUtils.saveString('name', '');
      SharedPrefUtils.removeData(CeValues.logValue);
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "logoutUser catch error $e");
    }
    notifyListeners();
  }

  void updateLogin(bool islogin, widgetRef) {
    try {
      isloggedIn = islogin;

      SharedPrefUtils.saveBool('login', islogin);
      widgetRef.watch(languageProvider).getallScreenLanguages();

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "updateLogin catch error $e");
    }
    notifyListeners();
  }

  updateFirstTime(bool first) {

    try {
      isFirstTime = first;

      SharedPrefUtils.saveBool("language-selected", true);
      SharedPrefUtils.saveBool('first', first);
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "updateFirstTime catch error $e");
    }
    notifyListeners();
  }
}

final appInitController = ChangeNotifierProvider<AppInit>((ref) {
  return AppInit();
});
