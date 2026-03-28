import 'dart:async';
import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/security/Screenshots.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:root_jailbreak_sniffer/rjsniffer.dart';

enum SecurityStatus { unknown, secured, notSecured }

// final appSecurityController =
//     StateNotifierProvider<AppSecurityController, SecurityStatus>(
//   (ref) => AppSecurityController(),
// );

class AppSecurityController extends ChangeNotifier {
  // Platform messages are asynchronous, so we initialize in an async method.
  static const platform = MethodChannel('flutter.native/helper');

  late StreamSubscription<void> _subscriptionCheck;

  SecurityStatus state = SecurityStatus.unknown;

  bool isSecured = false;

  bool isDebugged = false;

  bool isEmulator = false;

  bool isManualProxy = false;

  bool isCompromised = false;

  AppSecurityController() : super() {
    _subscriptionCheck =
        Stream<void>.periodic(Duration(seconds: 5)).listen((_) async {
      if(kDebugMode)
      {
        state = SecurityStatus.secured;
      }else{
        state = await checkAppSecurity();
      }
      notifyListeners();
    });
    Screenshots.disable();
  }

  Future<bool> checkManualProxy() async {
    bool isProxyEnabled = false;
    try {
      final bool result = await platform.invokeMethod("ManualProxy", {
        "isProxyEnabled": "",
      });
      isProxyEnabled = result;
    } on PlatformException catch (e) {
      ExceptionHandler().exceptionLog(msg: "checkManualProxy PlatformException ${e.message}");
    }
    return Future.value(isProxyEnabled);
  }

  Future<SecurityStatus> checkAppSecurity() async {
    isCompromised = await Rjsniffer.amICompromised() ?? false; //Detect JailBreak and Root
    isDebugged = await Rjsniffer.amIDebugged() ?? false; //Detect being Debugged
    isEmulator = await Rjsniffer.amIEmulator() ?? false; //Detect Emulator Environment
    isManualProxy = await checkManualProxy(); //await ProxyCheckerHelper.isManualProxyEnabled();

    if (isCompromised || isDebugged || isEmulator || isManualProxy) {
      isSecured = false;
      return SecurityStatus.notSecured;
    } else {
      isSecured = true;
      return SecurityStatus.secured;
    }
  }

  @override
  void dispose() {
    _subscriptionCheck.cancel();

    Screenshots.enable();

    super.dispose();
  }
}

final appSecurityController =
    ChangeNotifierProvider<AppSecurityController>((ref) {
  return AppSecurityController();
});
