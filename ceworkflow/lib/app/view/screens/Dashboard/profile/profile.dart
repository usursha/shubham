import 'dart:convert';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/feature/absent_request/presentation/pages/back_to_login_screen_page.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/pages/guidelines_page.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/pages/leaderboard_page.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/pages/scorecard_page.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/assigned_atm_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/widget/change_password.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/widget/help_faq.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/widget/notification.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/widget/privacy_t&c.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/AppInit/app_init.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/bottomNavigationBarViewModel/bottomNavigationBar_view_model.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/login_toolkit/ui/change_language.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/announcement_card_wrapper/announcement_card_wrapper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:open_file_plus/open_file_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../models/telemetry/telemetry_model.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  String name = '';
  String email = '';
  bool expandedTile = false;

  String appVersion = "";
  bool? isLogging = false;

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    getDetails();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (ref.watch(homeScreenController).apiCallStart != false) {
        ref.watch(homeScreenController).stopTimer();
      }

      ref.watch(profileController).getProfileImage();
      ref.watch(profileController).getHandlerDetails();
    });
  }

  getDetails() async {
    name = await SharedPrefUtils.getString('name') ?? '';
    email = await SharedPrefUtils.getString('userEmail') ?? '';

    appVersion = await getVersion();
    isLogging = await SharedPrefUtils.getBool(CeValues.logValue) ?? false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final profileScreenLtResponse = ref.watch(languageProvider).profileScreenLtResponse;
    return Scaffold(
      backgroundColor: Color(0XFFF2F2F2),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            ref.read(telemetryServiceController).collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on screen back button"));
            ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
            ref.watch(bottomNavigationBarViewModelProvider).notifyListeners();
          },
          child: Icon(
            Icons.arrow_back_ios,
            size: 17,
          ),
        ),
        title: Text(
          'My Profile',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
        // actions: [
        //   IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_outlined))
        // ],
      ),
      body: GestureDetector(
        onTap: () {
          ref.read(telemetryServiceController).collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Profile Screen"));
          FocusScopeNode currentFocus = FocusScope.of(context);
          if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
            currentFocus.focusedChild!.unfocus();
          }
        },
        child: Container(
          color: Color(0XFFF2F2F2),
          child: Column(
            children: [
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: AppVersionWidget(),
              ),
              SizedBox(
                height: 7,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: Column(
                      children: [
                        CardWidget(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15),
                                ),
                                color: Colors.white),
                            child: Column(
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Stack(
                                      children: [
                                        Card(
                                          elevation: 4,
                                          shadowColor: Colors.black,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(100),
                                          ),
                                          color: Colors.white,
                                          child: GestureDetector(
                                            onTap: () {
                                              ref
                                                  .read(telemetryServiceController)
                                                  .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on profile image avtar"));
                                              if (ref.watch(profileController).selectedImage != "") {
                                                profileViewDialog();
                                              }
                                            },
                                            child: CircleAvatar(
                                              radius: 50, // Adjust radius as needed
                                              backgroundColor: Colors.white,
                                              backgroundImage: ref.watch(profileController).isProfileAPILoad
                                                  ? null
                                                  : ref.watch(profileController).selectedImage != ""
                                                      ? MemoryImage(base64Decode(ref.watch(profileController).selectedImage!))
                                                      : null,
                                              child: ref.watch(profileController).isProfileAPILoad
                                                  ? SmallCircularLoader()
                                                  : ref.watch(profileController).selectedImage == ""
                                                      ? Icon(Icons.person, size: 40) // Adjust icon and size as needed
                                                      : null,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 2,
                                          right: 1,
                                          child: GestureDetector(
                                            onTap: () async {
                                              ref
                                                  .read(telemetryServiceController)
                                                  .collectEvent(CollectEvents(screen: "Profile Screen", action: "Show image picker option."));
                                              await _showImagePickerOptions(context);
                                            },
                                            child: Card(
                                              elevation: 4,
                                              shadowColor: Colors.black,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(100),
                                              ),
                                              color: Colors.white,
                                              child: Container(
                                                width: 30,
                                                height: 30,
                                                decoration: BoxDecoration(
                                                  color: Colors.red,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  Icons.camera_alt,
                                                  color: Colors.white,
                                                  size: 20,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.px,
                                ),
                                Text(
                                  name,
                                  style: TextStyleWrapper.textStyle500(letterSpacing: -0.4.px, fontSize: 17.px, color: ColorWrapper.blackColor1),
                                ),
                                SizedBox(
                                  height: 5.px,
                                ),
                                Text(email,
                                    style: TextStyleWrapper.textStyle400(
                                        letterSpacing: -0.4.px, fontSize: 13.px, color: ColorWrapper.controlBorderColor)),
                                SizedBox(
                                  height: 9.px,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                        '${profileScreenLtResponse != null ? profileScreenLtResponse.profileNoOfAtmAssigned ?? 'No. of ATM Assigned' : 'No. of ATM Assigned'} : ',
                                        style: TextStyleWrapper.textStyle400(letterSpacing: -0.4.px, fontSize: 15.px, color: ColorWrapper.greyColor)),
                                    Text('${ref.watch(homeScreenController).atmCount}',
                                        style:
                                            TextStyleWrapper.textStyle500(letterSpacing: -0.4.px, fontSize: 15.px, color: ColorWrapper.blackColor1)),
                                  ],
                                ),
                                SizedBox(
                                  height: 16.px,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        CardWidget(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15),
                                ),
                                color: Colors.white),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Field Services Co-Ordinator Details : ',
                                        style:
                                            TextStyleWrapper.textStyle500(letterSpacing: -0.4.px, fontSize: 16.px, color: ColorWrapper.blackColor1),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    children: [
                                      Text('Name : ',
                                          style: TextStyleWrapper.textStyle400(letterSpacing: -0.4.px, fontSize: 15.px, color: CeColors.grayColor)),
                                      Expanded(
                                        child: Text(
                                            '${ref.watch(profileController).handlerDetailsResponse != null ? ref.watch(profileController).handlerDetailsResponse?.handlerId ?? '' : ""}',
                                            style:
                                                TextStyleWrapper.textStyle400(letterSpacing: -0.4.px, fontSize: 15.px, color: CeColors.valueColor)),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    children: [
                                      Text('Mobile No. : ',
                                          style: TextStyleWrapper.textStyle400(letterSpacing: -0.4.px, fontSize: 15.px, color: CeColors.grayColor)),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () async {
                                            ref
                                                .read(telemetryServiceController)
                                                .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Mobile Number"));
                                            // DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
                                            // await ref.read(updateTicketDownTimeController).postCommonKnowlarityCall(agentContactNumber: ref
                                            //     .watch(profileController)
                                            //     .handlerDetailsResponse !=
                                            //     null
                                            //     ? ref
                                            //     .watch(profileController)
                                            //     .handlerDetailsResponse
                                            //     ?.mobileNo ??
                                            //     ''
                                            //     : "");
                                            // Navigator.of(NavigationService
                                            //     .navigatorKey.currentState!.context)
                                            //     .pop();

                                            final Uri phoneUri = Uri(
                                                scheme: 'tel',
                                                path: ref.watch(profileController).handlerDetailsResponse != null
                                                    ? ref.watch(profileController).handlerDetailsResponse?.mobileNo ?? ''
                                                    : "");
                                            if (await canLaunch(phoneUri.toString())) {
                                              await launch(phoneUri.toString());
                                            } else {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  backgroundColor: Colors.red,
                                                  content: Text('Could not launch $phoneUri'),
                                                ),
                                              );
                                              throw 'Could not launch $phoneUri';
                                            }
                                          },
                                          child: Text(
                                              '${ref.watch(profileController).handlerDetailsResponse != null ? ref.watch(profileController).handlerDetailsResponse?.mobileNo ?? '' : ""}',
                                              style: TextStyleWrapper.textStyle500(
                                                  letterSpacing: -0.4.px, fontSize: 15.px, color: ColorWrapper.lightBlueColor)),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),

                        InkWell(
                          onTap: () {
                            setState(() {
                              expandedTile = !expandedTile;
                            });
                          },
                          child: Container(
                            height: 6.h,
                            width: 100.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              color: ColorWrapper.whiteColor,
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 8),
                                      child: SvgPicture.asset(
                                        "assets/figma_2/icons/rank_details.svg",
                                        width: 20.sp,
                                        height: 20.sp,
                                        color: ColorWrapper.greyColor,
                                      ),
                                    ),
                                    Text(
                                      "Rank Details",
                                      maxLines: 1,
                                      style: TextStyleWrapper.textStyle400(fontSize: 16.sp, color: ColorWrapper.controlTextColor),
                                    )
                                  ],
                                ),
                                SvgPicture.asset(
                                  expandedTile ? "assets/figma_2/icons/arrow_up_red.svg" : "assets/figma_2/icons/arrow_down_red.svg",
                                  height: 20.sp,
                                  width: 20.sp,
                                ),
                              ],
                            ),
                          ),
                        ),

                        expandedTile
                            ? Container(
                                width: 100.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                  color: ColorWrapper.layerLevel2,
                                ),
                                margin: EdgeInsets.only(top: 4),
                                padding: EdgeInsets.all(12),
                                child: Column(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => LeaderboardPage()));
                                      },
                                      child: Container(
                                        width: 100.w,
                                        height: 5.h,
                                        alignment: Alignment.centerLeft,
                                        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF2F2F2)))),
                                        child: Text(
                                          "Leaderboard",
                                          style: TextStyleWrapper.textStyle400(fontSize: 15.sp, color: ColorWrapper.controlTextColor),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => ScorecardPage()));
                                      },
                                      child: Container(
                                        width: 100.w,
                                        height: 5.h,
                                        alignment: Alignment.centerLeft,
                                        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF2F2F2)))),
                                        child: Text(
                                          "My Scoreboard",
                                          style: TextStyleWrapper.textStyle400(fontSize: 15.sp, color: ColorWrapper.controlTextColor),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => GuidelinesPage()));
                                      },
                                      child: Container(
                                        width: 100.w,
                                        height: 5.h,
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          "Guidelines",
                                          style: TextStyleWrapper.textStyle400(fontSize: 15.sp, color: ColorWrapper.controlTextColor),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : const SizedBox(),

                        SizedBox(
                          height: 10,
                        ),

                        // AccordionWrapper(
                        //     controller: ExpansionTileController(),
                        //     title: "Rank Details",
                        //     leading: SvgPicture.asset("assets/figma_2/icons/rank_details.svg",width: 24,height: 24,color: ColorWrapper.greyColor,),
                        //     childrenBackgroundColor: ColorWrapper.whiteColor,
                        //     trailing: SvgPicture.asset("assets/figma_2/icons/arrow_down_red.svg",color: ColorWrapper.greyColor,),
                        //     isSelected: expandedTile,
                        //     borderColor: ColorWrapper.whiteColor,
                        //     children: [
                        //       Column(
                        //         children: [
                        //           InkWell(
                        //             onTap:()
                        //             {
                        //               Navigator.push(context, MaterialPageRoute(builder: (context) => LeaderboardPage()));
                        //             },
                        //             child: Container(
                        //               width: 100.w,
                        //               padding: const EdgeInsets.all(12.0),
                        //               decoration: BoxDecoration(
                        //                 border: Border(
                        //                   bottom: BorderSide(
                        //                     color: ColorWrapper.borderDefault
                        //                   )
                        //                 )
                        //               ),
                        //               child: Text(
                        //                 "Leaderboard",
                        //                 style: TextStyleWrapper.textStyle400(fontSize: 12,color: ColorWrapper.controlTextColor),
                        //               ),
                        //             ),
                        //           ),
                        //
                        //           InkWell(
                        //             onTap:()
                        //             {
                        //               Navigator.push(context, MaterialPageRoute(builder: (context) => ScorecardPage()));
                        //             },
                        //             child: Container(
                        //               width: 100.w,
                        //               padding: const EdgeInsets.all(12.0),
                        //               decoration: BoxDecoration(
                        //                   border: Border(
                        //                       bottom: BorderSide(
                        //                           color: ColorWrapper.borderDefault
                        //                       )
                        //                   )
                        //               ),
                        //               child: Text(
                        //                 "My Scoreboard",
                        //                 style: TextStyleWrapper.textStyle400(fontSize: 12,color: ColorWrapper.controlTextColor),
                        //               ),
                        //             ),
                        //           ),
                        //
                        //           InkWell(
                        //             onTap:()
                        //             {
                        //               Navigator.push(context, MaterialPageRoute(builder: (context) => GuidelinesPage()));
                        //             },
                        //             child: Container(
                        //               width: 100.w,
                        //               padding: const EdgeInsets.all(12.0),
                        //               child: Text(
                        //                 "Guidelines",
                        //                 style: TextStyleWrapper.textStyle400(fontSize: 12,color: ColorWrapper.controlTextColor),
                        //               ),
                        //             ),
                        //           ),
                        //         ],
                        //       )
                        //     ],
                        //     onExpansionChange: (value)
                        //     {
                        //       setState(() {
                        //         expandedTile = value;
                        //       });
                        //     }
                        // ),
                        //
                        // SizedBox(height: 10,),

                        CardWidget(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15),
                                ),
                                color: Colors.white),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  GestureDetector(
                                    onTap: () async {
                                      ref
                                          .read(telemetryServiceController)
                                          .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Notification Button"));
                                      DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);

                                      await ref.read(profileController).getManualTickets();

                                      Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();

                                      Navigator.push(
                                        context,
                                        PageRouteBuilder(
                                          pageBuilder: (context, animation, secondaryAnimation) => NotificationScreen(
                                            showBack: true,
                                          ),
                                          transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                            // Define the transition effect here (e.g., fade transition)
                                            var opacity = Tween(begin: 0.0, end: 1.0).animate(animation);
                                            return FadeTransition(opacity: opacity, child: child);
                                          },
                                        ),
                                        // MaterialPageRoute(
                                        //   builder: (context) => NotificationScreen(
                                        //     showBack: true,
                                        //   ),
                                        // ),
                                      );
                                    },
                                    child: getListTitle(
                                        icon: "assets/images/profile/bell_icon.svg",
                                        title:
                                            '${profileScreenLtResponse != null ? profileScreenLtResponse.profileNotification ?? 'Notification' : 'Notification'}'),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      ref
                                          .read(telemetryServiceController)
                                          .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Assigned Atm's Button"));
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => AssignedAtmScreen(
                                            showBack: true,
                                          ),
                                        ),
                                      );
                                    },
                                    child: getListTitle(
                                        icon: "assets/images/profile/list_of_atm_icon.svg",
                                        title:
                                            '${profileScreenLtResponse != null ? profileScreenLtResponse.profileListOfAtm ?? 'List of ATM' : 'List of ATM'}'),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      ref
                                          .read(telemetryServiceController)
                                          .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Language Change Button"));
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ChangeLanguage(),
                                        ),
                                      );
                                    },
                                    child: getListTitle(icon: "assets/images/profile/language_icon.svg", title: 'Languages Change'),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      ref
                                          .read(telemetryServiceController)
                                          .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Changed Password Button"));
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ChangePasswordScreen(),
                                        ),
                                      );
                                    },
                                    child: getListTitle(
                                        icon: "assets/images/profile/change_password_icon.svg",
                                        title:
                                            '${profileScreenLtResponse != null ? profileScreenLtResponse.profileChangePassword ?? 'Change Password' : 'Change Password'}'),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        CardWidget(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15),
                                ),
                                color: Colors.white),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      ref
                                          .read(telemetryServiceController)
                                          .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Privacy Policy Button"));
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => PrivacyTcScreen(),
                                        ),
                                      );
                                    },
                                    child: getListTitle(
                                        icon: "assets/images/profile/privacy_icon.svg",
                                        title:
                                            '${profileScreenLtResponse != null ? profileScreenLtResponse.profilePrivacyTnc ?? 'Privacy / T&C' : 'Privacy / T&C'}'),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      ref
                                          .read(telemetryServiceController)
                                          .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Help & FAQ Button"));
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => HelpFaqScreen(),
                                        ),
                                      );
                                    },
                                    child: getListTitle(
                                        icon: "assets/images/profile/help_faq_icon.svg",
                                        title:
                                            '${profileScreenLtResponse != null ? profileScreenLtResponse.profileHelpFaq ?? 'Help & FAQ' : 'Help & FAQ'}'),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  ((isLogging ?? false))
                                      ? Column(
                                          children: [
                                            GestureDetector(
                                              onTap: () async {
                                                ref
                                                    .read(telemetryServiceController)
                                                    .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on App Logs Button"));
                                                try {
                                                  final bool storageStatus = await Permission.manageExternalStorage.isGranted;
                                                  if (storageStatus) {
                                                    final data = OpenFile.open("/storage/emulated/0/Download/ce_log_data.txt",
                                                        type: "text/plain", uti: "public.plain-text");
                                                    // }else if(!storageStatus){
                                                    //   openAppSettings();
                                                  } else {
                                                    storagePermissionDialog();
                                                  }
                                                } catch (e) {
                                                  ExceptionHandler().exceptionLog(msg: "API Logs catch Error: $e");
                                                }
                                              },
                                              child: getListTitle(icon: "assets/images/profile/help_faq_icon.svg", title: 'App Logs'),
                                            ),
                                            SizedBox(
                                              height: 20.px,
                                            ),
                                          ],
                                        )
                                      : const SizedBox(),
                                  GestureDetector(
                                    onTap: () async {
                                      ref
                                          .read(telemetryServiceController)
                                          .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Logout Button"));
                                      // DialogUtils.showCustomDialogLogout(
                                      //     context, ref);
                                      AnnouncementCardWrapper.displayCard(
                                          context: context,
                                          height: 350,
                                          messageType: MessageType.error,
                                          submitButtonText: "Yes",
                                          title: "Confirmation Required!",
                                          subTitle: "Would you like to call it a day and log out now?",
                                          onSubmitClick: () async {
                                            ref
                                                .read(telemetryServiceController)
                                                .collectEvent(CollectEvents(screen: "Logout dialog Popup", action: "Taped on Yes button"));
                                            DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);

                                            await ref.read(profileController).logoutUser();

                                            if (ref.watch(homeScreenController).apiCallStart != false) {
                                              ref.watch(homeScreenController).stopTimer();
                                            }
                                            await SharedPrefUtils.saveBool("login", false);
                                            Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                                            ref.watch(appInitController).notifyListeners();
                                            Navigator.push(context, MaterialPageRoute(builder: (context) => BackToLoginPage()));
                                          });
                                    },
                                    child: getListTitle(
                                        icon: "assets/images/profile/logout_icon.svg",
                                        title: '${profileScreenLtResponse != null ? profileScreenLtResponse.profileLogout ?? 'Logout' : 'Logout'}',
                                        isLogout: true),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  getListTitle({required String icon, required String title, bool isLogout = false}) {
    return Row(
      children: [
        SvgPicture.asset(icon),
        SizedBox(
          width: 8,
        ),
        Expanded(
          child: Text(title,
              style: TextStyleWrapper.textStyle500(
                  letterSpacing: -0.4.px, fontSize: 17.sp, color: isLogout ? CeColors.redColor : ColorWrapper.blackColor1)),
        ),
        SvgPicture.asset(
          "assets/images/profile/arrow_right_icon.svg",
          height: 20.sp,
          width: 20.sp,
        )
      ],
    );
  }

  profileViewDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.transparent,
          content: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(image: DecorationImage(image: MemoryImage(base64Decode(ref.watch(profileController).selectedImage!)))),
          ),
        );
      },
    );
  }

  storagePermissionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Storage Permission'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Allow permission to write logs in local storage'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('cancel'),
              onPressed: () {
                ref
                    .read(telemetryServiceController)
                    .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on storage permission cancel button"));
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Okay'),
              onPressed: () async {
                ref
                    .read(telemetryServiceController)
                    .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on storage permission Okay button"));
                Navigator.of(context).pop();
                await Permission.manageExternalStorage.request();
              },
            ),
          ],
        );
      },
    );
  }

  Future<String> getVersion() async {
    final finalPackageInfo = await PackageInfo.fromPlatform();

    return finalPackageInfo.version;
  }

  void _launchPhoneDialer(String? phoneNumber) async {
    if (phoneNumber != null) {
      final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
      if (await canLaunch(phoneUri.toString())) {
        await launch(phoneUri.toString());
      } else {
        throw 'Could not launch $phoneUri';
      }
    }
  }

  Future<void> _showImagePickerOptions(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text('Select from Gallery'),
              onTap: () async {
                ref.read(telemetryServiceController).collectEvent(
                    CollectEvents(screen: "Profile Screen", action: "Taped on Select from gallery button while selecting image from profile"));
                await ref.watch(profileController).requestPermissions(1);
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Take a Photo'),
              onTap: () async {
                ref
                    .read(telemetryServiceController)
                    .collectEvent(CollectEvents(screen: "Profile Screen", action: "Taped on Take a Photo while selecting image from profile"));
                await ref.watch(profileController).requestPermissions(2);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
