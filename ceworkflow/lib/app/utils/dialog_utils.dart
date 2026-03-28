import 'dart:io';

import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/dashboard.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/current_uptime_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/machines_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/ticket_details_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/start_travel/start_travel_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_down_call_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/widget/notification.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/app_version_screen.dart';
import 'package:ceworkflow/app/view/screens/SplashScreen/auth-screen.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/bottomNavigationBarViewModel/bottomNavigationBar_view_model.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/res/colors.dart';
import 'package:ceworkflow/packages/login_toolkit/res/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:photo_view/photo_view.dart';

import '../../Controllers/telemetry/telemetry_controller.dart';
import '../models/telemetry/telemetry_model.dart';

class DialogUtils {
  static DialogUtils _instance = new DialogUtils.internal();

  DialogUtils.internal();

  factory DialogUtils() => _instance;

  static void showCustomDialog(BuildContext context,
      {required String title,
      String okBtnText = "Ok",
      String cancelBtnText = "Cancel",
      required Function()? okBtnFunction}) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            title: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image(
                    image: Svg(
                      'assets/images/login/green_tick.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'Your chosen language for communication has been set as',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          'English',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 28,
                              fontWeight: AppSize.fw700,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          'If you wish to modify the language later on, simply go to',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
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
                          'My Profile / Set Language.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: AppSize.fw700,
                              color: AppColor.redDarkColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.push(
                          NavigationService.navigatorKey.currentState!.context,
                          MaterialPageRoute(builder: (context) => Dashboard()));
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                      child: Text(
                        'Choose Another Language ',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: AppSize.fw600,
                          color: AppColor.greyLightColor,
                        ),
                      ),
                      onPressed: () => Navigator.pop(context))
                ],
              ),
            ),
          );
        });
  }

  static void showCurrentUptimeDialouge(
    BuildContext context,
  ) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            surfaceTintColor: Colors.transparent,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            content: Container(
              // height: MediaQuery.of(context).size.height - 430,
              width: MediaQuery.of(context).size.width - 80,
              child: Row(
                children: [
                  CurrentUpTimeWidget(
                    isPopup: true,
                  )
                ],
              ),
            ),
          );
        });
  }

  static void showMachinesDialouge(
    BuildContext context,
  ) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            surfaceTintColor: Colors.transparent,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            content: Container(
              // height: MediaQuery.of(context).size.height - 430,
              color: Colors.white,
              width: MediaQuery.of(context).size.width - 80,
              child: Row(
                children: [
                  MachinesWidget(
                    isPopup: true,
                  )
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogWorkMode(
      BuildContext context, WidgetRef ref, String atmId, String ticketno) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/green_tick.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'Your work mode details has been successfully conveyed to your reporting manager.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                      Navigator.pop(context);

                      try {
                        DialogUtils.showLoader(NavigationService
                            .navigatorKey.currentState!.context);
                        int? tempDT = await ref
                            .read(updateTicketDownTimeController)
                            .getUpdateTicketDownTime(atmId, ticketno);


                        if (tempDT == 1) {

                          ref.watch(updateTicketDownTimeController).updateEnable = true;
                          ref.watch(updateTicketDownTimeController).enableETA = true;
                          ref.watch(updateTicketDownTimeController).notifyListeners();
                          Navigator.of(NavigationService
                                  .navigatorKey.currentState!.context)
                              .pop();
                          Navigator.push(
                            NavigationService
                                .navigatorKey.currentState!.context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    UpdateTicketDownCallScreen()),
                          );
                        } else {
                          Navigator.of(NavigationService
                                  .navigatorKey.currentState!.context)
                              .pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.red,
                              content:
                                  Text('Something went wrong ,Try again !!!!'),
                            ),
                          );
                        }
                      } catch (e) {
                        Navigator.of(NavigationService
                                .navigatorKey.currentState!.context)
                            .pop();
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'View Ticket Details',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                      child: Text(
                        'Back to Home ',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: AppSize.fw600,
                          color: AppColor.greyLightColor,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);

                        Navigator.pop(context);
                      })
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogTravel(
      BuildContext context, WidgetRef ref, String atmId, String ticketno) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/green_tick.svg',
                    ),
                  ),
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
                          // 'Your update has been successfully communicated to your reporting manager.',
                          'Your update has been successfully communicated to your reporting manager.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {

                      try {
                        DialogUtils.showLoader(NavigationService
                            .navigatorKey.currentState!.context);

                        int? tempDT = await ref
                            .read(updateTicketDownTimeController)
                            .getUpdateTicketDownTime(atmId, ticketno);

                        if (tempDT == 1) {
                          Navigator.of(NavigationService
                                  .navigatorKey.currentState!.context)
                              .pop();
                          // Navigator.push(
                          //   NavigationService
                          //       .navigatorKey.currentState!.context,
                          //   MaterialPageRoute(
                          //       builder: (context) =>
                          //           UpdateTicketDownCallScreen()),
                          // );
                          Navigator.pop(context);
                          Navigator.pop(context);
                        } else {
                          Navigator.of(NavigationService
                                  .navigatorKey.currentState!.context)
                              .pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.red,
                              content:
                                  Text('Something went wrong ,Try again !!!!'),
                            ),
                          );
                        }
                      } catch (e) {
                        Navigator.of(NavigationService
                                .navigatorKey.currentState!.context)
                            .pop();
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  // TextButton(
                  //     child: Text(
                  //       'Back to Home ',
                  //       style: TextStyle(
                  //         fontSize: 15,
                  //         fontWeight: AppSize.fw600,
                  //         color: AppColor.greyLightColor,
                  //       ),
                  //     ),
                  //     onPressed: () {
                  //       Navigator.pop(context);
                  //
                  //       Navigator.pop(context);
                  //     })
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogTravelMode(
      BuildContext context, WidgetRef ref, String atmId, String ticketno) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/green_tick.svg',
                    ),
                  ),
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
                          'Your travel information has been successfully communicated to your reporting manager.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                      Navigator.pop(context);

                      // try {
                      //   DialogUtils.showLoader(NavigationService
                      //       .navigatorKey.currentState!.context);
                      //   int? tempDT = await ref
                      //       .read(updateTicketDownTimeController)
                      //       .getUpdateTicketDownTime(atmId, ticketno);

                      //   if (tempDT == 1) {
                      //     Navigator.of(NavigationService
                      //             .navigatorKey.currentState!.context)
                      //         .pop();
                      //     Navigator.push(
                      //       NavigationService
                      //           .navigatorKey.currentState!.context,
                      //       MaterialPageRoute(
                      //           builder: (context) =>
                      //               UpdateTicketDownCallScreen()),
                      //     );
                      //   } else {
                      //     Navigator.of(NavigationService
                      //             .navigatorKey.currentState!.context)
                      //         .pop();
                      //     ScaffoldMessenger.of(context).showSnackBar(
                      //       SnackBar(
                      //         backgroundColor: Colors.red,
                      //         content:
                      //             Text('Something went wrong ,Try again !!!!'),
                      //       ),
                      //     );
                      //   }
                      // } catch (e) {
                      //   Navigator.of(NavigationService
                      //           .navigatorKey.currentState!.context)
                      //       .pop();
                      // }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogLogout(BuildContext context, WidgetRef ref) {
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
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Image(
                      image: Svg(
                        'assets/images/login/red_question_mark.svg',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 680,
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
                          'Are you sure you want to logout?',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Text(
                            'Yes',
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Logout dialog Popup",
                                action: "Taped on Yes button"
                            ));
                            // Navigator.of(context).push(
                            //   MaterialPageRoute(builder: (context) => const NewScreen()));
                            Navigator.pop(NavigationService.navigatorKey.currentState!.context);


                            DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);

                            await ref.read(profileController).logoutUser();

                            Navigator.of(NavigationService
                                .navigatorKey.currentState!.context)
                                .pop();


                            await ref.read(appInitController).logoutUser();

                            if (ref.watch(homeScreenController).apiCallStart != false) {
                              ref.watch(homeScreenController).stopTimer();
                            }

                            ref.watch(appInitController).notifyListeners();


                          },
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  AppColor.redColor, // Background color
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Logout dialog Popup",
                                action: "Taped on No button"
                            ));
                            Navigator.pop(NavigationService.navigatorKey.currentState!.context);
                          },
                          child: const Text(
                            'No',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw600,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogDiscardCreateTicket(BuildContext context, WidgetRef ref) {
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
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Image(
                      image: Svg(
                        'assets/images/login/red_question_mark.svg',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 680,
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
                          'Are you sure you wish to discard the creation of a new task?',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Text(
                            'Yes',
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            Navigator.pop(NavigationService.navigatorKey.currentState!.context);
                            ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
                            ref.watch(bottomNavigationBarViewModelProvider).notifyListeners();
                          },
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                              AppColor.redColor, // Background color
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            Navigator.pop(NavigationService.navigatorKey.currentState!.context);
                          },
                          child: const Text(
                            'No',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw600,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
  }


  static void showCustomError(
      BuildContext context, String title, String subtitle) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_exclamation.svg',
                    ),
                  ),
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
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showDisableTicketMsg(
      BuildContext context, WidgetRef ref) {
    showDialog(
        context: context,
        barrierDismissible: false,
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_exclamation.svg',
                    ),
                  ),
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
                          "Ticket pending to dispatch from Helpdesk team.",
                          //'Ticket is Pending from HD(Help Desk) team',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          'you can not update ticket',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "Update Ticket Down call Screen",
                          action: "Tapped on Okay Button of "
                      ));
                      ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
                      ref.watch(bottomNavigationBarViewModelProvider).notifyListeners();
                      Navigator.push(
                          NavigationService.navigatorKey.currentState!.context,
                          MaterialPageRoute(builder: (context) => Dashboard()));
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogTimeOutError(BuildContext context, WidgetRef ref,
      DownCallListElement? downCallListElement) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            titlePadding: EdgeInsets.zero,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            title: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Image(
                    image: Svg(
                      'assets/images/login/red_question_mark.svg',
                    ),
                  ),
                ),
              ],
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 680,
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
                          "Your ticket with ID - \n\"${downCallListElement?.ticketNumber ?? ''}\" \nhas expired ${downCallListElement?.etaTimeout ?? ''} ago. \nWould you like to update it?",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Text(
                            'Yes',
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            Navigator.pop(context);

                            try {
                              DialogUtils.showLoader(NavigationService
                                  .navigatorKey.currentState!.context);
                              int? tempDT = await ref
                                  .read(updateTicketDownTimeController)
                                  .getUpdateTicketDownTime(
                                      downCallListElement!.atmId!,
                                      downCallListElement!.ticketNumber!);
                              await ref
                                  .read(updateTicketDownTimeController)
                                  .getUTRemarkSubCallType(broadCategory: downCallListElement.owner!, subCallType: downCallListElement.subcall ?? "");

                              await ref
                                  .read(updateTicketDownTimeController)
                                  .getUTRemarkBroadCategory(subCallType: downCallListElement.subcall!,ticketNumber: downCallListElement.ticketNumber!,atmID: downCallListElement.atmId!);

                              ref.read(updateTicketDownTimeController).selectedSubCallType = downCallListElement!.subcall ?? null;
                              ref.read(updateTicketDownTimeController).updateTicketRemarkCustomerList = null;
                              ref.read(updateTicketDownTimeController).notifyListeners();
                              await ref.watch(updateTicketDownTimeController).getUTRemarkCustomer(broadCategory: downCallListElement.owner ?? "", subCallType: downCallListElement.subcall ?? "");

                              if (tempDT == 1) {

                                ref.watch(updateTicketDownTimeController).updateEnable = true;
                                ref.watch(updateTicketDownTimeController).enableETA = true;
                                ref.watch(updateTicketDownTimeController).notifyListeners();
                                Navigator.of(NavigationService
                                        .navigatorKey.currentState!.context)
                                    .pop();
                                Navigator.push(
                                  NavigationService
                                      .navigatorKey.currentState!.context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          UpdateTicketDownCallScreen()),
                                );
                              } else {
                                Navigator.of(NavigationService
                                        .navigatorKey.currentState!.context)
                                    .pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content: Text(
                                        'Something went wrong ,Try again !!!!'),
                                  ),
                                );
                              }
                            } catch (e) {
                              Navigator.of(NavigationService
                                      .navigatorKey.currentState!.context)
                                  .pop();
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  AppColor.redColor, // Background color
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            Navigator.pop(context);

                            try {
                              DialogUtils.showLoader(NavigationService
                                  .navigatorKey.currentState!.context);
                              int? tempDT = await ref!
                                  .read(updateTicketDownTimeController)
                                  .getUpdateTicketDownTime(
                                      downCallListElement!.atmId!,
                                      downCallListElement!.ticketNumber!);

                              if (tempDT == 1) {
                                Navigator.of(NavigationService
                                        .navigatorKey.currentState!.context)
                                    .pop();
                                Navigator.push(
                                  NavigationService
                                      .navigatorKey.currentState!.context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          TicketDetailsWidgetScreen(
                                              downCallListElement.atmId!,
                                              downCallListElement
                                                  .ticketNumber!)),
                                );
                              } else {
                                Navigator.of(NavigationService
                                        .navigatorKey.currentState!.context)
                                    .pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content: Text(
                                        'Something went wrong ,Try again !!!!'),
                                  ),
                                );
                              }
                            } catch (e) {
                              Navigator.of(NavigationService
                                      .navigatorKey.currentState!.context)
                                  .pop();
                            }
                          },
                          child: const Text(
                            'No',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw600,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogImage(
      BuildContext context, WidgetRef ref, image) {
    showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            titlePadding: EdgeInsets.zero,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            content: Container(
              // height: MediaQuery.of(context).size.height - 680,
              width: MediaQuery.of(context).size.width - 80,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 400,
                      child: PhotoView(
                        backgroundDecoration:
                            BoxDecoration(color: Colors.transparent),
                        imageProvider: FileImage(
                          File(
                            image.file.path,
                          ),
                        ),
                        enableRotation: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  static void showUnauthorisedDialog(
      BuildContext context, String title, String subTitle, Function() tap) {
    showDialog(
        context: context,
        barrierDismissible: false,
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_exclamation.svg',
                    ),
                  ),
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
                          title,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          subTitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      NavigationService.navigatorKey.currentState!
                          .popUntil((route) => route.isFirst);
                      tap();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showChangePasswordSuccessDialog(
      BuildContext context, String title, String subTitle, Function() tap) {
    showDialog(
      barrierDismissible: false,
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
                  Image(
                    image: Svg(
                      'assets/images/login/green_tick.svg',
                    ),
                  ),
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
                          title,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          subTitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      NavigationService.navigatorKey.currentState!
                          .popUntil((route) => route.isFirst);
                      tap();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Login Now',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showLoader(
    BuildContext context,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor:
          Colors.black.withOpacity(0.5), // Make background semi-transparent
      builder: (BuildContext context) {
        return Center(
          child: SizedBox(
            width: 50,
            height: 50,
            child: LoadingIndicator(
              indicatorType: Indicator.ballGridPulse,
              colors: const [Colors.red],
              strokeWidth: 2,
              backgroundColor: Colors.transparent,
            ),
          ), // Loading indicator
        );
      },
    );
  }

  static void showCustomDialogCreatTicketSuccess(
      BuildContext context, WidgetRef ref, String atmId) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/green_tick.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'Your recent request has been successfully conveyed to your reporting manager.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);

                      // try {
                      //   DialogUtils.showLoader(NavigationService
                      //       .navigatorKey.currentState!.context);
                      //   int? tempDT = await ref
                      //       .read(updateTicketDownTimeController)
                      //       .getUpdateTicketDownTime(atmId, ticketno);

                      //   if (tempDT == 1) {
                      //     Navigator.of(NavigationService
                      //             .navigatorKey.currentState!.context)
                      //         .pop();
                      //     Navigator.push(
                      //       NavigationService
                      //           .navigatorKey.currentState!.context,
                      //       MaterialPageRoute(
                      //           builder: (context) =>
                      //               UpdateTicketDownCallScreen()),
                      //     );
                      //   } else {
                      //     Navigator.of(NavigationService
                      //             .navigatorKey.currentState!.context)
                      //         .pop();
                      //     ScaffoldMessenger.of(context).showSnackBar(
                      //       SnackBar(
                      //         backgroundColor: Colors.red,
                      //         content:
                      //             Text('Something went wrong ,Try again !!!!'),
                      //       ),
                      //     );
                      //   }
                      // } catch (e) {
                      //   Navigator.of(NavigationService
                      //           .navigatorKey.currentState!.context)
                      //       .pop();
                      // }

                          DialogUtils.showLoader(
                              NavigationService.navigatorKey.currentState!.context);

                          await ref.read(profileController).getManualTickets();

                          Navigator.of(NavigationService
                              .navigatorKey.currentState!.context)
                              .pop();

                          Navigator.push(
                            NavigationService
                                .navigatorKey.currentState!.context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    NotificationScreen(showBack: true,tabIndex: 2,)),
                          );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Track Request',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                      child: Text(
                        'Back to Home ',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: AppSize.fw600,
                          color: AppColor.greyLightColor,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        ref
                            .watch(bottomNavigationBarViewModelProvider)
                            .selectedIndex = 0;
                        ref
                            .watch(bottomNavigationBarViewModelProvider)
                            .notifyListeners();
                      })
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogCreatTicketErrorApi(
      BuildContext context, WidgetRef ref, String atmId) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_question_mark.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'Task couldn’t be submitted for ATM ID - ${atmId} successfully due to incorrect data input.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);

                      // try {
                      //   DialogUtils.showLoader(NavigationService
                      //       .navigatorKey.currentState!.context);
                      //   int? tempDT = await ref
                      //       .read(updateTicketDownTimeController)
                      //       .getUpdateTicketDownTime(atmId, ticketno);

                      //   if (tempDT == 1) {
                      //     Navigator.of(NavigationService
                      //             .navigatorKey.currentState!.context)
                      //         .pop();
                      //     Navigator.push(
                      //       NavigationService
                      //           .navigatorKey.currentState!.context,
                      //       MaterialPageRoute(
                      //           builder: (context) =>
                      //               UpdateTicketDownCallScreen()),
                      //     );
                      //   } else {
                      //     Navigator.of(NavigationService
                      //             .navigatorKey.currentState!.context)
                      //         .pop();
                      //     ScaffoldMessenger.of(context).showSnackBar(
                      //       SnackBar(
                      //         backgroundColor: Colors.red,
                      //         content:
                      //             Text('Something went wrong ,Try again !!!!'),
                      //       ),
                      //     );
                      //   }
                      // } catch (e) {
                      //   Navigator.of(NavigationService
                      //           .navigatorKey.currentState!.context)
                      //       .pop();
                      // }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                      child: Text(
                        'Back to Home ',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: AppSize.fw600,
                          color: AppColor.greyLightColor,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        ref
                            .watch(bottomNavigationBarViewModelProvider)
                            .selectedIndex = 0;
                        ref
                            .watch(bottomNavigationBarViewModelProvider)
                            .notifyListeners();
                      })
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogCreateTicketFailedApi(
      BuildContext context, WidgetRef ref, String msg) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_question_mark.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          msg,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);

                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogCreatTicketError(
      BuildContext context, WidgetRef ref, String atmId) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_exclamation.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'There was an error creating task for ATM ID - ${atmId}.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          'Please check your internet connection and try again.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogRemarkUpdateSuccess(
      BuildContext context, WidgetRef ref, String atmId) {
    showDialog(
      barrierDismissible: false,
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
                  Image(
                    image: Svg(
                      'assets/images/login/green_tick.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'Ticket ID - ${atmId} has been successfully updated.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                      Navigator.pop(context);

                      ref
                          .watch(bottomNavigationBarViewModelProvider)
                          .selectedIndex = 0;
                      ref
                          .watch(bottomNavigationBarViewModelProvider)
                          .notifyListeners();

                      ref.watch(homeScreenController).controllerTabHome = 2;
                      ref.watch(homeScreenController).controllerTabView = 2;
                      ref.watch(homeScreenController).notifyListeners();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                      child: Text(
                        'Back to Home ',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: AppSize.fw600,
                          color: AppColor.greyLightColor,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context);

                        ref
                            .watch(bottomNavigationBarViewModelProvider)
                            .selectedIndex = 0;
                        ref
                            .watch(bottomNavigationBarViewModelProvider)
                            .notifyListeners();

                        ref.watch(homeScreenController).controllerTabHome = 0;
                        ref.watch(homeScreenController).controllerTabView = 0;
                        ref.watch(homeScreenController).notifyListeners();
                      })
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogRemarkUpdateErrorApi(
      BuildContext context, WidgetRef ref, String atmId) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_question_mark.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'Task couldn’t be submitted for Ticket Number - ${atmId} successfully due to incorrect data input.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);

                      // try {
                      //   DialogUtils.showLoader(NavigationService
                      //       .navigatorKey.currentState!.context);
                      //   int? tempDT = await ref
                      //       .read(updateTicketDownTimeController)
                      //       .getUpdateTicketDownTime(atmId, ticketno);

                      //   if (tempDT == 1) {
                      //     Navigator.of(NavigationService
                      //             .navigatorKey.currentState!.context)
                      //         .pop();
                      //     Navigator.push(
                      //       NavigationService
                      //           .navigatorKey.currentState!.context,
                      //       MaterialPageRoute(
                      //           builder: (context) =>
                      //               UpdateTicketDownCallScreen()),
                      //     );
                      //   } else {
                      //     Navigator.of(NavigationService
                      //             .navigatorKey.currentState!.context)
                      //         .pop();
                      //     ScaffoldMessenger.of(context).showSnackBar(
                      //       SnackBar(
                      //         backgroundColor: Colors.red,
                      //         content:
                      //             Text('Something went wrong ,Try again !!!!'),
                      //       ),
                      //     );
                      //   }
                      // } catch (e) {
                      //   Navigator.of(NavigationService
                      //           .navigatorKey.currentState!.context)
                      //       .pop();
                      // }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                      child: Text(
                        'Back to Home ',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: AppSize.fw600,
                          color: AppColor.greyLightColor,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context);

                        ref
                            .watch(bottomNavigationBarViewModelProvider)
                            .selectedIndex = 0;
                        ref
                            .watch(bottomNavigationBarViewModelProvider)
                            .notifyListeners();
                      })
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogRemarkUpdateError(
      BuildContext context, WidgetRef ref, String atmId) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_exclamation.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'There was an error  Updating ETA for Ticket Number - ${atmId}.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          'Please check your internet connection and try again.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogTraveError(
    BuildContext context,
  ) {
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
                  Image(
                    image: Svg(
                      'assets/images/login/red_exclamation.svg',
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 500,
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
                          'Your travel information couldn’t be updated successfully.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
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
                          'Please check your internet connection and try again.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor, // Background color
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 18.0, right: 18),
                      child: const Text(
                        'Okay',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: AppColor.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogStillTraveling(BuildContext context, WidgetRef ref,
      DownCallListElement? downCallListElement, String atmId, ticketNumber) {
    showDialog(
        context: context,
        barrierDismissible: false,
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
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Image(
                      image: Svg(
                        'assets/images/login/red_question_mark.svg',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 680,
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
                          'Are you still traveling to the site?',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Text(
                            'Yes',
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: () {
                            ref.watch(homeScreenController).isTravellingModePopupOpen = false;
                            ref.watch(homeScreenController).notifyListeners();
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  AppColor.redColor, // Background color
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            ref.read(homeScreenController).isTravellingModePopupOpen = false;
                            ref.read(homeScreenController).notifyListeners();
                            Navigator.pop(context);

                            Navigator.push(
                              NavigationService
                                  .navigatorKey.currentState!.context,
                              MaterialPageRoute(
                                  builder: (context) => StartTravelScreen(
                                        downCallListElement:
                                            downCallListElement,
                                        atmId: atmId,
                                        ticketNumber: ticketNumber,
                                      )),
                            );
                          },
                          child: const Text(
                            'No',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw600,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
  }

  static void showCustomDialogWIPWorkMode({required BuildContext context,required WidgetRef ref,required String atmId, required String ticketNo, required String workMode}) {
    showDialog(
        context: context,
        barrierDismissible: false,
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
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Image(
                      image: Svg(
                        'assets/images/login/red_question_mark.svg',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              // height: MediaQuery.of(context).size.height - 680,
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
                          'Are you still at Site?',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: AppColor.blackColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Text(
                            'Yes',
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                          onPressed: () {
                            ref.read(homeScreenController).isWIPWorkModePopupOpen = false;
                            ref.read(homeScreenController).notifyListeners();
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor:
                              AppColor.redColor, // Background color
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                          onPressed: () async {
                            Navigator.pop(context);
                            ref.read(homeScreenController).updateWIPWorkMode(atmId: atmId, ticketNo: ticketNo, workMode: workMode, ref: ref);
                            ref.watch(homeScreenController).getTravelStatus(ref);
                          },
                          child: const Text(
                            'No',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw600,
                              color: AppColor.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
  }
}

extension StringCasingExtension on String {
  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';
  String toTitleCase() => replaceAll(RegExp(' +'), ' ')
      .split(' ')
      .map((str) => str.toCapitalized())
      .join(' ');
}
