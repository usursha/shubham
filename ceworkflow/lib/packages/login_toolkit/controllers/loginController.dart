// ignore_for_file: inference_failure_on_function_invocation

import 'dart:convert';

import 'package:ceworkflow/Controllers/telemetry/telemetry_controller.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/languageController.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/app_config_response_model.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/app_version_model.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/login_list_response.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/login_response_model.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/refresh_token_response.dart';
import 'package:ceworkflow/packages/login_toolkit/data/repository/auth_repo/login_repo.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/token_sampati_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginController extends ChangeNotifier {
  final _myRepo = UserRepo();

  LoginResponse? loginResponse;
  // LoginResponseModel? loginResponseModel;

  RefreshTokenResponse? refreshTokenResponse;

  bool isLoading = false;
  final Ref ref;

  bool expireOpenPopup = true;
  bool showPopup = true;


  bool rememberMe = false;
  bool? showPassword = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController userNameTEC = TextEditingController();
  TextEditingController userPasswordTEC = TextEditingController();

  AppConfigResponseModel? appConfigResponseModel;
  bool SSLCertificateExpired = false;

  LoginController(this.ref);

  Future<Map<String, dynamic>?> fetchLoginData(
      String userName,
      String password,
      Function(Map<String, dynamic>) callbackLogin,
      BuildContext context) async {
    try {
      final response = await _myRepo.getLoginData(userName, password);

      if (response.keys.first == 'true') {

        loginResponse = loginResponseFromJson(json.encode(response.values.first));

        // loginResponseModel = loginResponseModelFromJson(json.encode(response.values.first));

        if(loginResponse!.responseCode == 500)
        {
          DialogUtils.showUnauthorisedDialog(
              NavigationService.navigatorKey.currentContext!,
              'Alert',
              loginResponse!.message ?? "Invalid Username Or Password", () {
            if (ref.watch(homeScreenController).apiCallStart != false) {
              ref.watch(homeScreenController).stopTimer();
            }
            ref.read(appInitController).logoutUser();
          });
        }else if(loginResponse!.responseCode == 409){
          DialogUtils.showUnauthorisedDialog(
              NavigationService.navigatorKey.currentContext!,
              'Alert',
              loginResponse!.message ?? "Invalid Username Or Password", () {
            if (ref.watch(homeScreenController).apiCallStart != false) {
              ref.watch(homeScreenController).stopTimer();
            }
            ref.read(appInitController).logoutUser();
          });
        }else if(loginResponse!.responseCode == 401)
        {
          DialogUtils.showUnauthorisedDialog(
              NavigationService.navigatorKey.currentContext!,
              'Invalid Credentials',
              loginResponse!.message ?? "Invalid Username Or Password", () {
            if (ref.watch(homeScreenController).apiCallStart != false) {
              ref.watch(homeScreenController).stopTimer();
            }
            ref.read(appInitController).logoutUser();
          });
        }else{
          if(loginResponse != null)
          {
            await SharedPrefUtils.saveString('token', loginResponse!.data!.accessToken);
            await SharedPrefUtils.saveString('refreshToken', loginResponse!.data!.refreshToken);

            // await SharedPrefUtils.saveString('username', "${loginResponse!.representation!.userDetails!.username!}"); //Change
            //
            // // sampati_user_id
            //
            // String? name = await SharedPrefUtils.getString('username');

            await LanguageController().getUserDetails();

            ref.read(telemetryServiceController).startSendingEvents();
            await ref.read(telemetryServiceController).fetchDeviceInfo();
            await ref.read(telemetryServiceController).getUserId();

            // await ref.read(tokenSampatiController).fetchLoginData(userName ?? '');
            // await ref
            //     .read(targetedMtdCardSampatiController)
            //     .getSampatiDashboard(userName ?? ''); // kundan.kumar


            callbackLogin(response!);

          }else{
            DialogUtils.showUnauthorisedDialog(
                NavigationService.navigatorKey.currentContext!,
                'Invalid Credentials',
                loginResponse!.message ?? "Invalid Username Or Password", () {
              if (ref.watch(homeScreenController).apiCallStart != false) {
                ref.watch(homeScreenController).stopTimer();
              }
              ref.read(appInitController).logoutUser();
            });
          }

          // await SharedPrefUtils.saveString('name',
          //     "${loginResponse!.representation!.userDetails!.firstName!} ${loginResponse!.representation!.userDetails!.lastName!}");
          // await SharedPrefUtils.saveString(
          //     'email', "${loginResponse!.representation!.userDetails!.email!}");

          // await SharedPrefUtils.saveString('username', "kundan.kumar");

        }

        isLoading = false;
        notifyListeners();
      }


    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'fetchLoginData catch error: $e');

      isLoading = false;

      if (e.toString().contains("401")) {
        DialogUtils.showUnauthorisedDialog(context, 'Invalid Credentials',
            "Please enter valid username and password", () {});
      } else {
        DialogUtils.showCustomError(
            context, 'There was an error while login', e.toString());
      }

      callbackLogin({'false': null});
    }
    notifyListeners();
  }

  Future<Map<String, dynamic>?> fetchRefershToken() async {
    try {
      final response = await _myRepo.getRefreshTokenData();

      if (response.keys.first == 'true') {

        refreshTokenResponse = refreshTokenResponseFromJson(response.values.first);

        await SharedPrefUtils.saveString(
            'token', refreshTokenResponse!.accessToken!);
        await SharedPrefUtils.saveString(
            'refreshToken', refreshTokenResponse!.refreshToken!);

        expireOpenPopup = true;

        notifyListeners();
      }else{
        DialogUtils.showUnauthorisedDialog(
            NavigationService.navigatorKey.currentContext!,
            'Session timed out',
            "Your session has been timed out. Please login again", () {
          if (ref.watch(homeScreenController).apiCallStart != false) {
            ref.watch(homeScreenController).stopTimer();
          }
          showPopup == true;

          ref.read(appInitController).logoutUser();
        });
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'fetchRefershToken catch error: $e');

      isLoading = false;
      expireOpenPopup = true;
      notifyListeners();

      if (e.toString().contains("401")) {
        if (showPopup == true) {
          showPopup == false;
          DialogUtils.showUnauthorisedDialog(
              NavigationService.navigatorKey.currentContext!,
              'Session timed out',
              "Your session has been timed out. Please login again", () {
            if (ref.watch(homeScreenController).apiCallStart != false) {
              ref.watch(homeScreenController).stopTimer();
            }
            showPopup == true;

            ref.read(appInitController).logoutUser();
          });
        }
      } else {
        DialogUtils.showCustomError(
            NavigationService.navigatorKey.currentContext!,
            'There was an error while login',
            e.toString());
      }
    }
    notifyListeners();
  }

  Future<AppConfigResponseModel?> getAppVersion() async {
    try {
      final response = await _myRepo.getAppVersionData();
      if (response.keys.first == 'true') {

        appConfigResponseModel = appConfigResponseModelFromJson(response.values.first);

        SSLCertificateExpired = false;
        notifyListeners();
        return appConfigResponseModel;
      }

      notifyListeners();
      return appConfigResponseModel;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'getAppVersion catch error: $e');

      if(e.toString().contains("CERTIFICATE_VERIFY_FAILED"))
      {
        SSLCertificateExpired = true;
      }
      notifyListeners();

      return appConfigResponseModel;
    }
  }
}

final loginController = ChangeNotifierProvider<LoginController>((ref) {
  return LoginController(ref);
});
