import 'dart:io';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_windowmanager/flutter_windowmanager.dart';

class Screenshots {
  static Future<void> disable() async {
    if (Platform.isAndroid) {
      await _disableScreenshotsAndroid();
    } else if (Platform.isIOS) {
      await _disableScreenshotsIOS();
    }
  }

  static Future<void> enable() async {
    if (Platform.isAndroid) {
      await _clearAllScreenshotsAndroid();
    } else if (Platform.isIOS) {
      // await _disableScreenshotsIOS();
    }
  }

  static Future<void> _disableScreenshotsAndroid() async {
    try {
      await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
    } on PlatformException catch (e) {
      ExceptionHandler().exceptionLog(msg: "Error disabling screenshots on Android: ${e.message}");
    }
  }

  static Future<void> _clearAllScreenshotsAndroid() async {
    try {
      await FlutterWindowManager.clearFlags(FlutterWindowManager.FLAG_SECURE);
    } on PlatformException catch (e) {
      ExceptionHandler().exceptionLog(msg: "Error disabling screenshots on Android: ${e.message}");
    }
  }

  static Future<void> _disableScreenshotsIOS() async {
    const platform = MethodChannel('disable_screenshots');
    try {
      await platform.invokeMethod('disable');
    } on PlatformException catch (e) {
      ExceptionHandler().exceptionLog(msg: "Error disabling screenshots on iOS: ${e.message}");
    }
  }
}
