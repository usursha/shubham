// ignore_for_file: inference_failure_on_function_invocation

import 'dart:convert';
import 'dart:math';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/security/Screenshots.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/language_list_response.dart';
import 'package:ceworkflow/packages/login_toolkit/data/models/user_details_response.dart' as ustd;
import 'package:ceworkflow/packages/login_toolkit/data/repository/language_repo/language_repo.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math' as math;

class ColorModel {
  Color bgColor;
  Color textColor;
  ColorModel({required this.bgColor,required this.textColor});
}

class LanguageController extends ChangeNotifier {
  final _langRepo = LanguageRepo();
  final Random random = Random();
  List<ColorModel> languageColors = [
    ColorModel(bgColor: Color(0xFFFBE8E7), textColor: Color(0xFF8E2720)),
    ColorModel(bgColor: Color(0xFFEBEBEB), textColor: Color(0xFF4D4D4D)),
    ColorModel(bgColor: Color(0xFFEEE7FD), textColor: Color(0xFF523692)),
    ColorModel(bgColor: Color(0xFFE4F8F9), textColor: Color(0xFF3A4E4B)),
    ColorModel(bgColor: Color(0xFFEAF4FE), textColor: Color(0xFF144C8F)),
    ColorModel(bgColor: Color(0xFFEBF0FE), textColor: Color(0xFF1D2C83)),
    ColorModel(bgColor: Color(0xFFE9F5ED), textColor: Color(0xFF13490B)),
    ColorModel(bgColor: Color(0xFFF9F3D2), textColor: Color(0xFF942D00)),
    ColorModel(bgColor: Color(0xFFFBE8F0), textColor: Color(0xFF860B34)),
    ColorModel(bgColor: Color(0xFFF8E8FD), textColor: Color(0xFF860B34)),
    ColorModel(bgColor: Color(0xFFDCFCF2), textColor: Color(0xFF085F44)),
    ColorModel(bgColor: Color(0xFFF0ECE9), textColor: Color(0xFF6B3119)),
    ColorModel(bgColor: Color(0xFFE9EBF6), textColor: Color(0xFF222B5D)),
    ColorModel(bgColor: Color(0xFFF4F8D3), textColor: Color(0xFF464D0A)),
    ColorModel(bgColor: Color(0xFF464D0A), textColor: Color(0xFF083B5E)),
    ColorModel(bgColor: Color(0xFFEAF7EB), textColor: Color(0xFF0E4C13)),
    ColorModel(bgColor: Color(0xFFFBE8E7), textColor: Color(0xFF8E2720)),
    ColorModel(bgColor: Color(0xFFEBEBEB), textColor: Color(0xFF4D4D4D)),
    ColorModel(bgColor: Color(0xFFEEE7FD), textColor: Color(0xFF523692)),
    ColorModel(bgColor: Color(0xFFE4F8F9), textColor: Color(0xFF3A4E4B)),
    ColorModel(bgColor: Color(0xFFEAF4FE), textColor: Color(0xFF144C8F)),
    ColorModel(bgColor: Color(0xFFEBF0FE), textColor: Color(0xFF1D2C83)),
    ColorModel(bgColor: Color(0xFFE9F5ED), textColor: Color(0xFF13490B)),
    ColorModel(bgColor: Color(0xFFF9F3D2), textColor: Color(0xFF942D00)),
    ColorModel(bgColor: Color(0xFFFBE8F0), textColor: Color(0xFF860B34)),
    ColorModel(bgColor: Color(0xFFF8E8FD), textColor: Color(0xFF860B34)),
    ColorModel(bgColor: Color(0xFFDCFCF2), textColor: Color(0xFF085F44)),
    ColorModel(bgColor: Color(0xFFF0ECE9), textColor: Color(0xFF6B3119)),
    ColorModel(bgColor: Color(0xFFE9EBF6), textColor: Color(0xFF222B5D)),
    ColorModel(bgColor: Color(0xFFF4F8D3), textColor: Color(0xFF464D0A)),
    ColorModel(bgColor: Color(0xFF464D0A), textColor: Color(0xFF083B5E)),
    ColorModel(bgColor: Color(0xFFEAF7EB), textColor: Color(0xFF0E4C13)),
    ColorModel(bgColor: Color(0xFFFBE8E7), textColor: Color(0xFF8E2720)),
    ColorModel(bgColor: Color(0xFFEBEBEB), textColor: Color(0xFF4D4D4D)),
  ];

  String selectedLanguage = 'en';
  String selectedLanguageName = 'English';

  List<LangaugeList> langaugeList = [];
  ustd.UserDetailsResponse? userDetailsResponse;

  BuildContext? contextLan;

  void getLanguage() async {
    try {
      final response = await _langRepo.getLanguageList();

      if (response.keys.first == 'true') {
        langaugeList = langaugeListFromJson(response.values.first);
        // col = generateRandomColors(langaugeList.length);
        notifyListeners();
      }

    } catch (e) {

      ExceptionHandler().exceptionLog(msg: "getLanguage catch error $e");
    }
  }

  getUserDetails() async {
    try {
      final response = await _langRepo.getUserDetails();
      if (response.keys.first == 'true') {

        Map<String, dynamic> userDetailsMap = response.values.first;
        var userDetails = ustd.UserDetailsResponse.fromJson(userDetailsMap);
         if(userDetails.responseCode == 200){

           if(userDetails.data != null){
             ustd.Data data = userDetails.data ?? ustd.Data();

             if(data.isScreenEnable == 1) {
               Screenshots.enable();
             } else {
               Screenshots.disable();
             }

             await SharedPrefUtils.saveBool(CeValues.logValue, data.isLogEnable == 1);
             await SharedPrefUtils.saveString('username', "${data.username}"); //Change
             await SharedPrefUtils.saveString('firstName', "${data.firstName}");
             await SharedPrefUtils.saveString('lastName', "${data.lastName}");
             await SharedPrefUtils.saveString('name', "${data.firstName} ${data.lastName}");
             await SharedPrefUtils.saveString('userEmail', "${data.userEmail}");
             await SharedPrefUtils.saveString('employeeCode', "${data.employeeCode}");
             await SharedPrefUtils.saveString('circleArea', "${data.circleArea}");
             await SharedPrefUtils.saveString('zone', "${data.zone}");
             await SharedPrefUtils.saveString('contact_number', "");
             notifyListeners();
           }


         }
         else if(userDetailsResponse?.data ==  null){
           ScaffoldMessenger.of(contextLan!).showSnackBar(
             SnackBar(
               content: Text("UserDetails Not Found"),
               backgroundColor: Colors.red,
             ),
           );
         }

         //
        // await SharedPrefUtils.saveString('username', "${userDetailsResponse!.data!.userEmail!}"); //Change
        // await SharedPrefUtils.saveString('firstName', "${userDetailsResponse!.data!.firstName}");
        // await SharedPrefUtils.saveString('lastName', "${userDetailsResponse!.data!.lastName}");
        // await SharedPrefUtils.saveString('name', "${userDetailsResponse!.data!.firstName} ${userDetailsResponse!.data!.lastName}");
        // await SharedPrefUtils.saveString('userEmail', "${userDetailsResponse!.data!.userEmail!}");
        // await SharedPrefUtils.saveString('employeeCode', "${userDetailsResponse!.data!.employeeCode!}");
        // await SharedPrefUtils.saveString('circleArea', "${userDetailsResponse!.data!.circleArea!}");
        // await SharedPrefUtils.saveString('zone', "${userDetailsResponse!.data!.zone!}");
        // await SharedPrefUtils.saveString('contact_number', "");

        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUserDetails catch error $e");
    }
  }

  List<Color> generateRandomColors(int count) {
    List<Color> colors = [];
    for (int i = 0; i < count; i++) {
      // colors.add(Color((math.Random().nextDouble() * 0xFFFFFF).toInt())
      //     .withOpacity(0.5));

      // colors.add(Color.fromARGB(
      //   255,
      //   random.nextInt(256),
      //   random.nextInt(256),
      //   random.nextInt(256),
      // ));
      // colors.add(Color(Random().nextInt(0xffffffff))
      //     .withAlpha(0xff)
      //     .withOpacity(0.01));

      // colors.add(Color((math.Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1.0));
      colors.add(Colors.primaries[Random().nextInt(Colors.primaries.length)].shade100);
    }
    return colors;
  }

  void selectLanguage(LangaugeList language) {
    selectedLanguage = language.languageCode;
    selectedLanguageName = language.name;

    notifyListeners();
  }

  Future<void> languageInit(BuildContext context) async {
    selectedLanguage = await SharedPrefUtils.getString('local') ?? 'en';
    context.setLocale(Locale(selectedLanguage));
    contextLan = context;
    notifyListeners();
  }

  void setlanguage(BuildContext context, WidgetRef ref) {
    SharedPrefUtils.saveString('local', selectedLanguage);
    context.setLocale(Locale(selectedLanguage));

    ref.read(languageProvider).getallScreenLanguages();
    ref.read(languageProvider).notifyListeners();

    notifyListeners();
  }
}

final languageController = ChangeNotifierProvider<LanguageController>((ref) {
  return LanguageController();
});
