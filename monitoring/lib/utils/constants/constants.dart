import 'package:another_flushbar/flushbar_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:monitoring/api/response_handler.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/core/common_state.dart';
import 'package:monitoring/features/login/presentation/bloc/login_bloc.dart';
import 'package:monitoring/features/login/presentation/bloc/login_event.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Separators {
  static const String underscore = "_";
  static const String space = " ";
  static const String dot = ".";
}

class User {
  static const String isLoggedIn = 'isLoggedIn';

  static const String refreshToken = 'refreshToken';

  static const String accessToken = 'accessToken';
  static const String message = 'message';

  static const String userId = 'userId';

  static const String userName = 'userName';

  static const String userFirstName = 'userFirstName';

  static const String userLastName = 'userLastName';

  static String userEmail = 'userEmail';

  static String userLoginTime = 'userLoginTime';

  static logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    prefs.setBool(User.isLoggedIn, false);
    prefs.remove(User.accessToken);
    prefs.remove(User.refreshToken);
  }
}

class TableFilter {
  static ValueNotifier<DateTime> fromDate =
      ValueNotifier(DateTime.now().subtract(const Duration(days: 1)));

  static ValueNotifier<DateTime> toDate = ValueNotifier(DateTime.now());
}
