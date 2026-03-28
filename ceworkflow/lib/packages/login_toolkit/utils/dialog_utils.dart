import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/dashboard.dart';
import 'package:ceworkflow/app/view/shared/custom_button_widget.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/bottomNavigationBarViewModel/bottomNavigationBar_view_model.dart';
import 'package:ceworkflow/packages/login_toolkit/controllers/languageController.dart';
import 'package:ceworkflow/packages/login_toolkit/res/colors.dart';
import 'package:ceworkflow/packages/login_toolkit/res/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../app/view_model/LanguageController/language_controller.dart';

class DialogUtils {
  static DialogUtils _instance = new DialogUtils.internal();

  DialogUtils.internal();

  factory DialogUtils() => _instance;

  static void showCustomDialog(BuildContext context, WidgetRef ref,
      String selectedLanguage, String selectedLanguageName) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (dialogContex) {
          String getLang(dashboardScreenLtResponse, dyStr, stStr) {
            return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
          }
          String getProfileLang(profileLangResposne, dyStr, stStr){
            return "${profileLangResposne != null? dyStr ?? stStr : stStr}";
          }

          final dashboardScreenLtResponse =
              ref.watch(languageProvider).dashboardScreenLtResponse;
          final profileScreenLtResponse = ref.watch(languageProvider).profileScreenLtResponse;
          return ResponsiveSizer(
              context: context,
              builder: (context, orentation, screenType) {
                return AlertDialog(
                  backgroundColor: ColorWrapper.whiteColor,
                  insetPadding: EdgeInsets.zero,
                  titlePadding: EdgeInsets.zero,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  content: Container(
                    width: MediaQuery.of(dialogContex).size.width - 80,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                            child: SvgPicture.asset(
                          'assets/images/success_icon.svg',
                        )),
                        Container(
                          margin: EdgeInsets.only(top: 24),
                          width: double.infinity,
                          child: Text(
                              // '${getLang(dashboardScreenLtResponse,
                              //     dashboardScreenLtResponse?.dashboardYourChosenLanguageForCommunicationHasBeenSetAs,
                              //     'Your chosen language for communication \n has been set as')}',
                            '${getProfileLang(profileScreenLtResponse,
                                profileScreenLtResponse?.profileYourChosenLanguageForCommunicationHasBeenSetAs,
                                'Your chosen language for communication \n has been set as')}',

                              textAlign: TextAlign.center,
                              softWrap: true,
                              maxLines: 2,
                              style: TextStyleWrapper.textStyle400(
                                color: ColorWrapper.blackColor1,
                                fontSize: 14.px,
                              )),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 16),
                          child: Text(
                              //'${ref.watch(languageController).selectedLanguageName}',
                              '${getLang(dashboardScreenLtResponse,
                                  dashboardScreenLtResponse?.dashboardLanguage,

                                  ref.watch(languageController).selectedLanguageName)}',
                              // '${getProfileLang(profileScreenLtResponse,
                              //     profileScreenLtResponse?.profileLanguage,
                              //     ref.watch(languageController).selectedLanguageName)}',
                              textAlign: TextAlign.center,
                              style: TextStyleWrapper.textStyle700(
                                  fontSize: 22.sp,
                                  color: ColorWrapper.blackColor1,
                                  letterSpacing: -0.4.px)),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 16.px),
                          child: Text(
                              //'If you wish to modify the language later on, simply go to',
                              // '${getLang(dashboardScreenLtResponse,
                              //     dashboardScreenLtResponse?.dashboardIfYouWishToModifyTheLanguageLaterOnSimplyGoToMyProfileSetLanguage,
                              //     'If you wish to modify the language later on, simply go to ')}',
                              '${getProfileLang(profileScreenLtResponse,
                                  profileScreenLtResponse?.profileIfYouWishToModifyTheLanguageLaterOnSimplyGoTo,
                                  'If you wish to modify the language later on, simply go to')}',
                              textAlign: TextAlign.center,
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 15.sp,
                                  letterSpacing: -0.8.px,
                                  color: ColorWrapper.greyColorLight)),
                        ),
                        SizedBox(
                          height: 3,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                  '${getProfileLang(profileScreenLtResponse,
                                      profileScreenLtResponse?.profileMyProfileSetLanguage,
                                      'My Profile/Set Language')}',
                                  textAlign: TextAlign.center,
                                  style: TextStyleWrapper.textStyle400(
                                      fontSize: 15.sp,
                                      color: ColorWrapper.redColorDark)),
                            ),
                          ],
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 24.px),
                          width: 130.px,
                          child: CustomButtonWidget(
                              ref: ref,
                              screenName: "Language Screen",
                              text: "Okay",
                              height: 42,
                              onClick: () {
                                ref.read(languageController).setlanguage(context, ref);
                                ref.read(languageController).notifyListeners();
                                ref.read(appInitController).updateFirstTime(false);
                                ref.read(appInitController).notifyListeners();
                                Navigator.pop(context);
                              }),
                        ),
                        TextButton(
                            child: Text(
                              '${getProfileLang(profileScreenLtResponse,
                                  profileScreenLtResponse?.profileChooseAnotherLanguage,
                                  'Choose Another Language')}',
                              style: TextStyleWrapper.textStyle600(
                                fontSize: 15.px,
                                color: Color(0xFF737373),
                              ),
                            ),
                            onPressed: () => Navigator.pop(context))
                      ],
                    ),
                  ),
                );
              });
        });
  }


  static void showChangeLanguageDialog(BuildContext context, WidgetRef ref,
      String selectedLanguage, String selectedLanguageName) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (dialogContex) {
          String getLang(dashboardScreenLtResponse, dyStr, stStr) {
            return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
          }
          String getProfileLang(profileLangResposne, dyStr, stStr){
            return "${profileLangResposne != null? dyStr ?? stStr : stStr}";
          }

          final dashboardScreenLtResponse =
              ref.watch(languageProvider).dashboardScreenLtResponse;
          final profileScreenLtResponse = ref.watch(languageProvider).profileScreenLtResponse;
          return ResponsiveSizer(
              context: context,
              builder: (context, orentation, screenType) {
                return AlertDialog(
                  backgroundColor: ColorWrapper.whiteColor,
                  insetPadding: EdgeInsets.zero,
                  titlePadding: EdgeInsets.zero,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  content: Container(
                    width: MediaQuery.of(dialogContex).size.width - 80,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                            child: SvgPicture.asset(
                              'assets/images/success_icon.svg',
                            )),
                        Container(
                          margin: EdgeInsets.only(top: 24),
                          width: double.infinity,
                          child: Text(
                            // '${getLang(dashboardScreenLtResponse,
                            //     dashboardScreenLtResponse?.dashboardYourChosenLanguageForCommunicationHasBeenSetAs,
                            //     'Your chosen language for communication \n has been set as')}',
                              '${getProfileLang(profileScreenLtResponse,
                                  profileScreenLtResponse?.profileYourChosenLanguageForCommunicationHasBeenSetAs,
                                  'Your chosen language for communication \n has been set as')}',

                              textAlign: TextAlign.center,
                              softWrap: true,
                              maxLines: 2,
                              style: TextStyleWrapper.textStyle400(
                                color: ColorWrapper.blackColor1,
                                fontSize: 14.px,
                              )),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 16),
                          child: Text(
                            //'${ref.watch(languageController).selectedLanguageName}',
                              '${getLang(dashboardScreenLtResponse,
                                  dashboardScreenLtResponse?.dashboardLanguage,

                                  ref.watch(languageController).selectedLanguageName)}',
                              // '${getProfileLang(profileScreenLtResponse,
                              //     profileScreenLtResponse?.profileLanguage,
                              //     ref.watch(languageController).selectedLanguageName)}',
                              textAlign: TextAlign.center,
                              style: TextStyleWrapper.textStyle700(
                                  fontSize: 22.sp,
                                  color: ColorWrapper.blackColor1,
                                  letterSpacing: -0.4.px)),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 16.px),
                          child: Text(
                            //'If you wish to modify the language later on, simply go to',
                            // '${getLang(dashboardScreenLtResponse,
                            //     dashboardScreenLtResponse?.dashboardIfYouWishToModifyTheLanguageLaterOnSimplyGoToMyProfileSetLanguage,
                            //     'If you wish to modify the language later on, simply go to ')}',
                              '${getProfileLang(profileScreenLtResponse,
                                  profileScreenLtResponse?.profileIfYouWishToModifyTheLanguageLaterOnSimplyGoTo,
                                  'If you wish to modify the language later on, simply go to')}',
                              textAlign: TextAlign.center,
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 15.sp,
                                  letterSpacing: -0.8.px,
                                  color: ColorWrapper.greyColorLight)),
                        ),
                        SizedBox(
                          height: 3,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                  '${getProfileLang(profileScreenLtResponse,
                                      profileScreenLtResponse?.profileMyProfileSetLanguage,
                                      'My Profile/Set Language')}',
                                  textAlign: TextAlign.center,
                                  style: TextStyleWrapper.textStyle400(
                                      fontSize: 15.sp,
                                      color: ColorWrapper.redColorDark)),
                            ),
                          ],
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 24.px),
                          width: 130.px,
                          child: CustomButtonWidget(
                              ref: ref,
                              screenName: "Language Scrren",
                              text: "Okay",
                              height: 42,
                              onClick: () {
                                ref.read(languageController).setlanguage(context, ref);
                                ref.read(languageController).notifyListeners();
                                Navigator.pop(context);
                                ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
                                ref.watch(bottomNavigationBarViewModelProvider).notifyListeners();
                                Navigator.pop(context);
                              }),
                        ),
                        TextButton(
                            child: Text(
                              '${getProfileLang(profileScreenLtResponse,
                                  profileScreenLtResponse?.profileChooseAnotherLanguage,
                                  'Choose Another Language')}',
                              style: TextStyleWrapper.textStyle600(
                                fontSize: 15.px,
                                color: Color(0xFF737373),
                              ),
                            ),
                            onPressed: () => Navigator.pop(context))
                      ],
                    ),
                  ),
                );
              });
        });
  }


  static void showCustomLoginDialog(
    BuildContext context, {
    required String iconName,
    String? title,
    String? subtitle,
    required String buttonName,
    required bool showHome,
    required Function()? onPressedHome,
    required Function()? onPressed,
  }) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            titlePadding: EdgeInsets.zero,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            title: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Image(
                  //   image: Svg(
                  //     'assets/images/login/$iconName.svg',
                  //   ),
                  // ),
                  SvgPicture.asset('assets/images/login/$iconName.svg')
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 600,
              width: MediaQuery.of(context).size.width - 80,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          '$title',
                          textAlign: TextAlign.center,
                          style: TextStyleWrapper.textStyle400(
                              color: ColorWrapper.blackColor1, fontSize: 17.px),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          '$subtitle',
                          textAlign: TextAlign.center,
                          // style: GoogleFonts.lato(
                          //   textStyle: const TextStyle(
                          //     fontSize: 15,
                          //     fontWeight: AppSize.fw400,
                          //     color: AppColor.greyLightColor,
                          //   ),
                          // ),
                          style: TextStyleWrapper.textStyle400(
                              color: ColorWrapper.controlBorderColor,
                              fontSize: 15.px),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    // style: ElevatedButton.styleFrom(
                    //   backgroundColor: AppColor.redColor, // Background color
                    // ),
                    style: ButtonStyle(
                        padding: MaterialStateProperty.all<EdgeInsets>(
                            EdgeInsets.symmetric(horizontal: 20, vertical: 8)),
                        backgroundColor:
                            MaterialStateProperty.all<Color>(AppColor.redColor),
                        shape:
                            MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          side: BorderSide(color: AppColor.redColor),
                        ))),
                    onPressed: onPressed,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: Text(
                        '$buttonName',
                        // style: TextStyle(
                        //   fontSize: 17,
                        //   fontWeight: AppSize.fw600,
                        //   color: AppColor.whiteColor,
                        // ),
                        style: TextStyleWrapper.textStyle600(
                            color: ColorWrapper.whiteColor, fontSize: 17.px),
                      ),
                    ),
                  ),
                  if (showHome)
                    TextButton(
                        child: Text(
                          'Back to Home ',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: AppSize.fw600,
                            color: AppColor.greyLightColor,
                          ),
                        ),
                        onPressed: onPressedHome)
                ],
              ),
            ),
          );
        });
  }
}
