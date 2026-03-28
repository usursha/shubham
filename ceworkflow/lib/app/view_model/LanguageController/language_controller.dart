import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/models/language_model/profile_screen_translation_model.dart';
import 'package:ceworkflow/app/models/language_model/ticket_screen_translation_model.dart';
import 'package:ceworkflow/app/repository/language_repo/Language_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageProvider extends ChangeNotifier {
  final _languageRepo = LanguageRepo();

  ProfileScreenLtResponse? profileScreenLtResponse = null;
  DashboardScreenLtResponse? dashboardScreenLtResponse = null;
  TicketScreenLtResponse? ticketScreenLtResponse = null;
  Ref ref;
  LanguageProvider(this.ref);

  getallScreenLanguages() {
    getProfileScreenTransalation();
    getDashboardScreenTransalation();
    getTicketScreenTransalation();
    notifyListeners();
  }

  void getProfileScreenTransalation() async {
    try {
      final response =
          await _languageRepo.getProfileScreenTransalationData('profile', ref);

      if (response.keys.first == 'true') {

        profileScreenLtResponse =
            profileScreenLtResponseFromJson(response.values.first);
        notifyListeners();
      }


      notifyListeners();
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getProfileScreenTransalation catch error $e");
    }
  }

  void getDashboardScreenTransalation() async {
    try {
      final response = await _languageRepo.getProfileScreenTransalationData(
          'dashboard', ref);

      if (response.keys.first == 'true') {

        dashboardScreenLtResponse =
            dashboardScreenLtResponseFromJson(response.values.first);
        notifyListeners();
      }


      notifyListeners();
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getDashboardScreenTransalation Catch error $e");
    }
  }

  void getTicketScreenTransalation() async {
    try {
      final response =
          await _languageRepo.getProfileScreenTransalationData('ticket', ref);

      if (response.keys.first == 'true') {

        ticketScreenLtResponse =
            ticketScreenLtResponseFromJson(response.values.first);
        notifyListeners();
      }

      notifyListeners();
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTicketScreenTransalation catch error $e");
    }
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }

  String getTickLang(ticketScreenLtResponse, dyStr, stStr) {
    return "${ticketScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }
}

final languageProvider = ChangeNotifierProvider<LanguageProvider>((ref) {
  return LanguageProvider(ref);
});
