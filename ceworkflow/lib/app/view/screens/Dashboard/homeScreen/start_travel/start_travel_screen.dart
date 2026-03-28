import 'dart:ui';

import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/start_travel_request.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/start_travel/widget/CustomeTileIssueCard.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/custom_button_widget.dart';
import 'package:ceworkflow/app/view/shared/custom_date_picker.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_start_travel_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class StartTravelScreen extends ConsumerStatefulWidget {
  DownCallListElement? downCallListElement;

  String? atmId;
  String? ticketNumber;

  StartTravelScreen(
      {super.key, this.downCallListElement, this.atmId, this.ticketNumber});

  @override
  _StartTravelScreenState createState() => _StartTravelScreenState();
}

class _StartTravelScreenState extends ConsumerState<StartTravelScreen> {

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
     // ref.watch(updateTicketStartTravelController).reset();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Scaffold(
        backgroundColor: CeColors.backgroundColor,
        appBar: AppBar(
          centerTitle: true,
          leading: GestureDetector(
              onTap: ()=> Navigator.pop(context),
              child: SizedBox(
                  height: 24,
                  width: 24,
                  child: Center(
                    child: SvgPicture.asset("assets/images/back_icon.svg",
                      height: 24,
                      width: 24,),
                  )
              )
          ),
          title: Text(
            '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardStartTravel, 'Start Travel')}',
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 17,
                fontWeight: AppSize.fw600,
                color: Color(0XFF2D2D2D),
              ),
            ),
          ),
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.all(10),
          child: CustomButtonWidget(
            ref: ref,
            screenName: "Start Travel",
            text: "Update",
            onClick: () async
            {
              StartTravelRequest startTravelRequest = StartTravelRequest();

              if (ref.watch(updateTicketStartTravelController).selectedAtSite == 'Yes' &&
                  ref.watch(updateTicketStartTravelController).selectedOptionWorkMode != '') {
                DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
                startTravelRequest.atSite = true;
                startTravelRequest.workMode = ref.watch(updateTicketStartTravelController).selectedOptionWorkMode;
                startTravelRequest.atmId = widget.atmId;
                startTravelRequest.ticketNo = widget.ticketNumber;


                int? tempDT = await ref
                    .read(updateTicketStartTravelController)
                    .addStartTravel(startTravelRequest);

                ref.watch(updateTicketStartTravelController).selectedAtSite = '';
                ref.watch(updateTicketStartTravelController).selectedOptionWorkMode = '';
                ref.watch(updateTicketStartTravelController).selectedOptionTravel = '';
                ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = '';
                ref.watch(updateTicketStartTravelController).selectedDate = null;
                ref.watch(updateTicketStartTravelController).selectedTime = null;
                ref.watch(updateTicketStartTravelController).ETADate = '';
                ref.watch(updateTicketStartTravelController).startTime = '';
                ref.watch(updateTicketStartTravelController).travelDurationTime = '';
                ref.watch(updateTicketStartTravelController).notifyListeners();

                if (tempDT == 1) {
                  ref.watch(homeScreenController).getHomeScreen(ref);
                  // ref.watch(homeScreenController).getTravelStatus(ref);
                  Navigator.of(NavigationService
                      .navigatorKey.currentState!.context)
                      .pop();

                  DialogUtils.showCustomDialogWorkMode(
                    context,
                    ref,
                    widget.atmId!,
                    widget.ticketNumber!,
                  );
                } else {
                  Navigator.of(NavigationService
                      .navigatorKey.currentState!.context)
                      .pop();
                  DialogUtils.showCustomDialogTraveError(context);

                }
              }

              if (ref.watch(updateTicketStartTravelController).selectedAtSite == 'No' &&
                  ref.watch(updateTicketStartTravelController).selectedOptionTravel == 'No') {
                DialogUtils.showLoader(NavigationService
                    .navigatorKey.currentState!.context);
                startTravelRequest.atSite = false;

                startTravelRequest.travellingToSite = false;
                startTravelRequest.atmId = widget.atmId;
                startTravelRequest.ticketNo = widget.ticketNumber;

                int? tempDT = await ref.read(updateTicketStartTravelController).addStartTravel(startTravelRequest);
                ref.watch(updateTicketStartTravelController).selectedAtSite = '';
                ref.watch(updateTicketStartTravelController).selectedOptionWorkMode = '';
                ref.watch(updateTicketStartTravelController).selectedOptionTravel = '';
                ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = '';
                ref.watch(updateTicketStartTravelController).selectedDate = null;
                ref.watch(updateTicketStartTravelController).selectedTime = null;
                ref.watch(updateTicketStartTravelController).ETADate = '';
                ref.watch(updateTicketStartTravelController).startTime = '';
                ref.watch(updateTicketStartTravelController).travelDurationTime = '';
                ref.watch(updateTicketStartTravelController).notifyListeners();

                if (tempDT == 1) {
                  ref.watch(homeScreenController).getHomeScreen(ref);
                  // ref.watch(homeScreenController).getTravelStatus(ref);
                  Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                  DialogUtils.showCustomDialogTravel(context, ref, widget.atmId!, widget.ticketNumber!);
                  // DialogUtils.showCustomDialogWorkMode(context, ref);
                } else {
                  Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                  DialogUtils.showCustomDialogTraveError(context);

                }
              }

              if (ref.watch(updateTicketStartTravelController).selectedAtSite == 'No' &&
                  ref.watch(updateTicketStartTravelController).selectedOptionTravel == 'Yes' &&
                  ref.watch(updateTicketStartTravelController).selectedOptionTravelMode != '') {
                int te = validateField();

                if (te == 0) {
                  return;
                }
                DialogUtils.showLoader(NavigationService
                    .navigatorKey.currentState!.context);
                // DialogUtils.showCustomDialogTravel(context);

                startTravelRequest.atSite = false;

                startTravelRequest.travellingToSite = true;
                startTravelRequest.atmId = widget.atmId;
                startTravelRequest.ticketNo = widget.ticketNumber;

                startTravelRequest.travelMode =
                    ref.watch(updateTicketStartTravelController).selectedOptionTravelMode;

                startTravelRequest.travelEtaDateTime =
                "${ref.watch(updateTicketStartTravelController).ETADate} ${ref.watch(updateTicketStartTravelController).startTime}";


                startTravelRequest.travelEtaTime = ref
                    .watch(updateTicketStartTravelController)
                    .startTime;

                startTravelRequest.travelDuration = ref
                    .watch(updateTicketStartTravelController)
                    .travelDurationTime;


                int? tempDT = await ref
                    .read(updateTicketStartTravelController)
                    .addStartTravel(startTravelRequest);


                ref.watch(updateTicketStartTravelController).selectedAtSite = '';
                ref.watch(updateTicketStartTravelController).selectedOptionWorkMode = '';
                ref.watch(updateTicketStartTravelController).selectedOptionTravel = '';
                ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = '';
                ref.watch(updateTicketStartTravelController).selectedDate = null;
                ref.watch(updateTicketStartTravelController).selectedTime = null;
                ref.watch(updateTicketStartTravelController).ETADate = '';
                ref.watch(updateTicketStartTravelController).startTime = '';
                ref.watch(updateTicketStartTravelController).travelDurationTime = '';
                ref.watch(updateTicketStartTravelController).notifyListeners();


                if (tempDT == 1) {
                  ref.watch(homeScreenController).getHomeScreen(ref);
                  // ref.watch(homeScreenController).getTravelStatus(ref);
                  Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();

                  ref.watch(updateTicketStartTravelController).reset();
                  DialogUtils.showCustomDialogTravelMode(context, ref,
                      widget.atmId!, widget.ticketNumber!);
                  // DialogUtils.showCustomDialogWorkMode(context, ref);
                } else {
                  Navigator.of(NavigationService
                      .navigatorKey.currentState!.context)
                      .pop();

                  DialogUtils.showCustomDialogTraveError(context);
                }
              }

            }
            ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15,),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                SizedBox(
                  height: 10,
                ),

                CustomTileIssueCard(downCallListElement: widget.downCallListElement),

                SizedBox(height: 10,),

                CardWidget(
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(15),
                        ),
                        color: Colors.white),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAreYouAtThisSite, 'Are you at this site?')}',
                              style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                          ),

                          SizedBox(height: 10,),

                          Column(
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    width: 25.sp,
                                    height: 25.sp,
                                    child: Radio<String>(
                                      activeColor: Color(0XFFB1000E),
                                      value: 'Yes',
                                      groupValue: ref.watch(updateTicketStartTravelController).selectedAtSite,
                                      onChanged: (value) {
                                        ref.watch(updateTicketStartTravelController).selectedAtSite = value!;
                                        ref.watch(updateTicketStartTravelController).selectedOptionTravel = '';
                                        ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = '';
                                        ref.watch(updateTicketStartTravelController).notifyListeners();
                                      },
                                    ),
                                  ),
                                  Text(
                                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardYesNo!.split('/')[0], 'Yes')}',
                                      style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.valueColor)
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.0),
                              Row(
                                children: [
                                  SizedBox(
                                    width: 25.sp,
                                    height: 25.sp,
                                    child: Radio<String>(
                                      activeColor: Color(0XFFB1000E),
                                      value: 'No',
                                      groupValue: ref.watch(updateTicketStartTravelController).selectedAtSite,
                                      onChanged: (value) {
                                        ref.watch(updateTicketStartTravelController).selectedAtSite = value!;
                                        ref.watch(updateTicketStartTravelController).selectedOptionTravel = '';
                                        ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = '';
                                        ref.watch(updateTicketStartTravelController).notifyListeners();
                                        // });
                                      },
                                    ),
                                  ),
                                  Text(
                                      '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardYesNo!.split('/')[1], 'No')}',
                                      style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                                  ),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 10.0),

                          getWorkModeType(lpc, dashboardScreenLtResponse),
                          SizedBox(height: 10.0),

                          getTravelType(lpc, dashboardScreenLtResponse),
                          SizedBox(height: 10.0),

                          getTravelMode(lpc, dashboardScreenLtResponse)

                          //third
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  height: 30,
                )

                //bottom padding
              ],
            ),
          ),
        ));
  }

  Widget getWorkModeType(lpc, DashboardScreenLtResponse? dashboardScreenLtResponse) {
    return ref.watch(updateTicketStartTravelController).selectedAtSite == 'Yes'
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardWorkMode, 'Please select your work mode')}',
                  style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
              ),
              SizedBox(height: 10.0),
              Column(
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'WIP_AT_WORK',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionWorkMode,
                          onChanged: (value) {
                              ref.watch(updateTicketStartTravelController).selectedOptionWorkMode = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                          },
                        ),
                      ),
                      Text(
                        'WIP at site',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'LEGAL_POLICE',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionWorkMode,
                          onChanged: (value) {
                              ref.watch(updateTicketStartTravelController).selectedOptionWorkMode = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                          },
                        ),
                      ),
                      Text(
                        'Legal/Police',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                ],
              ),
            ],
          )
        : Container();
  }

  Widget getTravelType(
      lpc, DashboardScreenLtResponse? dashboardScreenLtResponse) {
    return ref.watch(updateTicketStartTravelController).selectedAtSite == 'No'
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardWillYouBeTravellingToThisSite, 'Will you be travelling to this site?')}',
                  style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
              ),
              SizedBox(height: 10.0),
              Column(
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'Yes',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionTravel,
                          onChanged: (value) {
                            // setState(() {
                              ref.watch(updateTicketStartTravelController).selectedOptionTravel = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                            // });
                          },
                        ),
                      ),
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardYesNo!.split('/')[0], 'Yes')}',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'No',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionTravel,
                          onChanged: (value) {
                            // setState(() {
                              ref.watch(updateTicketStartTravelController).selectedOptionTravel = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                            // });
                          },
                        ),
                      ),
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardYesNo!.split('/')[1], 'No')}',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                ],
              ),
            ],
          )
        : Container();
  }

  Widget getTravelMode(lpc, DashboardScreenLtResponse? dashboardScreenLtResponse) {
    var modeTr =
        dashboardScreenLtResponse?.dashboardBikeBusRainCabAuto!.split('/');
    return ref.watch(updateTicketStartTravelController).selectedOptionTravel == 'Yes'
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardYourModeOfTravel, 'Your mode of travel')}',
                  style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
              ),
              SizedBox(height: 10.0),
              Column(
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'BIKE',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionTravelMode,
                          onChanged: (value) {
                            // setState(() {
                              ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                            // });
                          },
                        ),
                      ),
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, modeTr?[0] ?? '', 'Bike')}',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'BUS',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionTravelMode,
                          onChanged: (value) {
                            // setState(() {
                              ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                            // });
                          },
                        ),
                      ),
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, modeTr?[1] ?? '', 'Bus')}',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'TRAIN',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionTravelMode,
                          onChanged: (value) {
                            // setState(() {
                              ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                            // });
                          },
                        ),
                      ),
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, modeTr?[2] ?? '', 'Train')}',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'CAB',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionTravelMode,
                          onChanged: (value) {
                            // setState(() {
                              ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                            // });
                          },
                        ),
                      ),
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, modeTr?[3] ?? '', 'Cab')}',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0),
                  Row(
                    children: [
                      SizedBox(
                        width: 25.sp,
                        height: 25.sp,
                        child: Radio<String>(
                          activeColor: Color(0XFFB1000E),
                          value: 'AUTO',
                          groupValue: ref.watch(updateTicketStartTravelController).selectedOptionTravelMode,
                          onChanged: (value) {
                            // setState(() {
                              ref.watch(updateTicketStartTravelController).selectedOptionTravelMode = value!;
                              ref.watch(updateTicketStartTravelController).notifyListeners();
                            // });
                          },
                        ),
                      ),
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, modeTr?[4] ?? '', 'Auto')}',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardProvideEtaForSiteVisit, 'Provide ETA for Site Visit')}',
                          style: TextStyleWrapper.textStyle500(fontSize: 16.sp, color: CeColors.blackColor)
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardDate, 'Date')}: ',
                                  style: TextStyleWrapper.textStyle400(fontSize: 16.sp, color: CeColors.blackColor)
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                height: 40,
                                child: TextField(
                                  onTap: () {

                                    ref.watch(updateTicketStartTravelController).startTime = "";
                                    ref.watch(updateTicketStartTravelController).travelDurationTime = "";
                                    ref.watch(updateTicketStartTravelController).selectedTime = null;
                                    ref.watch(updateTicketStartTravelController).tec.text = '';
                                    ref.watch(updateTicketStartTravelController).notifyListeners();

                                    customDatePicker(
                                        context: context,
                                        onSubmit: (pickedDate)
                                        {
                                          if (pickedDate != null)
                                              setState(() {
                                                ref
                                                    .watch(
                                                        updateTicketStartTravelController)
                                                    .selectedDate = pickedDate;
                                                DateFormat dateFormat =
                                                    DateFormat("dd/MM/yyyy");

                                                String string =
                                                    dateFormat.format(pickedDate);
                                                ref
                                                    .watch(
                                                        updateTicketStartTravelController)
                                                    .ETADate = string;
                                              });
                                        }
                                    );

                                  },
                                  textAlign: TextAlign.start,
                                  readOnly: true,
                                  keyboardType: TextInputType.text,
                                  decoration: InputDecoration(
                                    hintText:
                                        '${ref.watch(updateTicketStartTravelController).ETADate?.toString() ?? ''}',
                                    hintStyle: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 16.sp),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                          width: 1,
                                          style: BorderStyle.none,
                                          color: Colors.grey),
                                    ),
                                    suffixIcon: Icon(Icons.calendar_month),
                                    contentPadding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )),
                          SizedBox(
                            width: 10,
                          ),
                          Expanded(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardEta, 'ETA')}: ',
                                  style: TextStyleWrapper.textStyle400(fontSize: 16.sp, color: CeColors.blackColor)
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                height: 40,
                                child: TextField(
                                  onTap: () {

                                    showTimePicker(
                                      builder: (context, child) {
                                        return MediaQuery(
                                          data:
                                              MediaQuery.of(context).copyWith(
                                            alwaysUse24HourFormat:
                                                false, // Force 12-hour format
                                          ),
                                          child: Theme(
                                            data: Theme.of(context).copyWith(
                                              colorScheme: ColorScheme.light(
                                                  primary: Colors
                                                      .white, // Header background color
                                                  onPrimary: Colors
                                                      .red, // Header text color
                                                  surface: Colors
                                                      .white, // Background color of the calendar
                                                  onSurface: Color(
                                                      0XFFF2F2F2), // Text color of the calendar
                                                  secondary: Colors
                                                      .red, // Color for the selected date
                                                  surfaceVariant:
                                                      Color(0XFFF2F2F2)),
                                              timePickerTheme:
                                                  TimePickerThemeData(
                                                backgroundColor: Colors
                                                    .white, // Background color of the time picker dialog
                                                hourMinuteTextColor: MaterialStateColor
                                                    .resolveWith((states) =>
                                                        states.contains(
                                                                MaterialState
                                                                    .selected)
                                                            ? Colors.red
                                                            : Colors.black),
                                                hourMinuteColor: MaterialStateColor
                                                    .resolveWith((states) =>
                                                        states.contains(
                                                                MaterialState
                                                                    .selected)
                                                            ? Color(
                                                                0XFFFFEBEE)
                                                            : Color(
                                                                0XFFF2F2F2)),
                                                dialHandColor: Colors
                                                    .red, // Color of the dial hand
                                                dialTextColor: MaterialStateColor
                                                    .resolveWith((states) =>
                                                        states.contains(
                                                                MaterialState
                                                                    .selected)
                                                            ? Colors.white
                                                            : Colors.black),
                                                entryModeIconColor: Colors
                                                    .red, // Entry mode icon color
                                                dayPeriodTextColor: MaterialStateColor
                                                    .resolveWith((states) =>
                                                        states.contains(
                                                                MaterialState
                                                                    .selected)
                                                            ? Colors.red
                                                            : Color(
                                                                0XFF737373)), // AM/PM text color
                                                dayPeriodColor: MaterialStateColor
                                                    .resolveWith((states) =>
                                                        states.contains(
                                                                MaterialState
                                                                    .selected)
                                                            ? Color(
                                                                0XFFFFEBEE)
                                                            : Colors.white),
                                                dayPeriodShape:
                                                    RoundedRectangleBorder(
                                                  side: BorderSide(
                                                      color: Colors.red,
                                                      width:
                                                          2), // Border color for AM/PM
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4),
                                                ),
                                              ),
                                              buttonTheme: ButtonThemeData(
                                                textTheme:
                                                    ButtonTextTheme.primary,
                                              ),
                                              textButtonTheme:
                                                  TextButtonThemeData(
                                                style: TextButton.styleFrom(
                                                  foregroundColor: Colors
                                                      .red, // Button text color
                                                ),
                                              ),
                                            ),
                                            child: child!,
                                          ),
                                        );
                                      },
                                      context: context,
                                      initialTime: ref
                                              .watch(
                                                  updateTicketStartTravelController)
                                              .selectedTime ??
                                          TimeOfDay.now(),
                                    ).then((picked) {
                                      if (picked != null &&
                                          picked !=
                                              ref
                                                  .watch(
                                                      updateTicketStartTravelController)
                                                  .selectedTime) {
                                        // Check if the selected time is in the past
                                        final now = TimeOfDay.now();
                                        final nowDate = DateTime.now();

                                        final today = DateTime(nowDate.year,
                                            nowDate.month, nowDate.day);

                                        if (ref
                                                .watch(
                                                    updateTicketStartTravelController)
                                                .selectedDate ==
                                            today) {
                                          if (picked.hour < now.hour ||
                                              (picked.hour == now.hour &&
                                                  picked.minute <
                                                      now.minute)) {
                                            // Show an error message or handle the case as needed
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                backgroundColor: Colors.red,
                                                content: Text(
                                                    'Cannot select past time.'),
                                              ),
                                            );
                                            ref
                                                .watch(
                                                    updateTicketStartTravelController)
                                                .travelDurationTime = '';
                                            ref
                                                .watch(
                                                    updateTicketStartTravelController)
                                                .tec
                                                .text = '';
                                            setState(() {});
                                          } else {
                                            setState(() {
                                              if (ref
                                                      .watch(
                                                          updateTicketStartTravelController)
                                                      .selectedDate ==
                                                  null) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    backgroundColor:
                                                        Colors.red,
                                                    content: Text(
                                                        'Please Select Date First !!!'),
                                                  ),
                                                );

                                                return;
                                              }

                                              ref
                                                  .watch(
                                                      updateTicketStartTravelController)
                                                  .selectedTime = picked;


                                              ref
                                                  .watch(
                                                      updateTicketStartTravelController)
                                                  .startTime = formatTime(picked);
                                              // ref
                                              //     .watch(
                                              //         updateTicketStartTravelController)
                                              //     .selectedTime!
                                              //     .format(context)
                                              //     .toString();

                                              ref
                                                      .watch(
                                                          updateTicketStartTravelController)
                                                      .travelDurationTime =
                                                  getDiff(
                                                      "${ref.watch(updateTicketStartTravelController).ETADate} ${ref.watch(updateTicketStartTravelController).startTime}");

                                              ref
                                                      .watch(
                                                          updateTicketStartTravelController)
                                                      .tec
                                                      .text =
                                                  ref
                                                      .watch(
                                                          updateTicketStartTravelController)
                                                      .travelDurationTime;
                                            });
                                          }
                                        } else {
                                          setState(() {
                                            if (ref
                                                    .watch(
                                                        updateTicketStartTravelController)
                                                    .selectedDate ==
                                                null) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  backgroundColor: Colors.red,
                                                  content: Text(
                                                      'Please Select Date First !!!'),
                                                ),
                                              );

                                              return;
                                            }
                                            ref
                                                .watch(
                                                    updateTicketStartTravelController)
                                                .selectedTime = picked;


                                            ref
                                                .watch(
                                                    updateTicketStartTravelController)
                                                .startTime = formatTime(picked);

                                            ref
                                                    .watch(
                                                        updateTicketStartTravelController)
                                                    .travelDurationTime =
                                                getDiff(
                                                    "${ref.watch(updateTicketStartTravelController).ETADate} ${ref.watch(updateTicketStartTravelController).startTime}");
                                            ref
                                                    .watch(
                                                        updateTicketStartTravelController)
                                                    .tec
                                                    .text =
                                                ref
                                                    .watch(
                                                        updateTicketStartTravelController)
                                                    .travelDurationTime;
                                          });
                                        }
                                      }
                                    });
                                  },
                                  textAlign: TextAlign.start,
                                  readOnly: true,
                                  keyboardType: TextInputType.text,
                                  decoration: InputDecoration(
                                    hintText:
                                        '${ref.watch(updateTicketStartTravelController).selectedTime?.format(context) ?? ''}',
                                    hintStyle: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 16.sp),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                          width: 1,
                                          style: BorderStyle.none,
                                          color: Colors.grey),
                                    ),
                                    suffixIcon: Icon(Icons.calendar_month),
                                    contentPadding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )),
                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Row(
                        children: [
                          Expanded(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTarvelDuration, 'Travel Duration')}: ',
                                  style: TextStyleWrapper.textStyle400(fontSize: 16.sp, color: CeColors.blackColor)
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                height: 40,
                                child: TextField(
                                  // onTap: () {
                                  //   showTimePicker(
                                  //     context: context,
                                  //     initialTime:
                                  //         _selectedTimeTravelDuration,
                                  //   ).then((pickedTime) {
                                  //     if (pickedTime != null)
                                  //       setState(() {
                                  //         _selectedTimeTravelDuration =
                                  //             pickedTime;

                                  //         var replacingTime =
                                  //             _selectedTimeTravelDuration!.replacing(
                                  //                 hour:
                                  //                     _selectedTimeTravelDuration!
                                  //                         .hour,
                                  //                 minute:
                                  //                     _selectedTimeTravelDuration!
                                  //                         .minute);

                                  //         String formattedTime = replacingTime
                                  //                 .hour
                                  //                 .toString() +
                                  //             ":" +
                                  //             replacingTime.minute.toString();
                                  //         _travelDurationTime = formattedTime;
                                  //       });
                                  //   });
                                  // },
                                  textAlign: TextAlign.start,
                                  readOnly: true,
                                  keyboardType: TextInputType.text,
                                  controller: ref
                                      .watch(
                                          updateTicketStartTravelController)
                                      .tec,
                                  decoration: InputDecoration(
                                    hintText: '',
                                    hintStyle: TextStyle(fontSize: 16),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                          width: 1,
                                          style: BorderStyle.none,
                                          color: Colors.grey),
                                    ),
                                    // suffixIcon: Icon(Icons.calendar_month),
                                    contentPadding: EdgeInsets.only(
                                      left: 10,
                                      right: 10,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )),
                          Expanded(child: Container())
                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          )
        : Container();
  }

  String getDiff(String givenDateTimeString) {
    // Parse the given string into a DateTime object

    DateFormat format = DateFormat("dd/MM/yyyy HH:mm");

    DateTime givenDateTime = format.parse(givenDateTimeString);

    // DateTime givenDateTime = DateTime.parse(givenDateTimeString);

    // Get the current time
    DateTime currentTime = DateTime.now();

    // Calculate the time difference
    Duration difference = givenDateTime.difference(currentTime);


    // Parse the duration string into a Duration object
    Duration duration = parseDurationString(difference.toString());

    // Get hours and minutes from the duration
    int hours = duration.inHours;
    int minutes = duration.inMinutes
        .remainder(60); // Get remaining minutes after extracting hours

    // Print the hours and minutes

    return "$hours:$minutes";
  }

  // Function to parse the date/time string into a format accepted by DateTime.parse
  String parseDateTimeString(String input) {
    List<String> parts = input.split(' ');
    List<String> dateParts = parts[0].split('/');
    dateParts.length;

    String formattedDateTime =
        '${dateParts[2]}-${dateParts[1]}-${dateParts[0]} ${parts[1]}';

    return formattedDateTime;
  }

  // Function to parse the duration string into a Duration object
  Duration parseDurationString(String input) {
    List<String> parts = input.split(':');
    int hours = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);
    int seconds = int.parse(parts[2].split('.')[0]);
    int milliseconds = int.parse(parts[2]
        .split('.')[1]
        .substring(0, 3)); // Truncate milliseconds to 3 digits
    return Duration(
        hours: hours,
        minutes: minutes,
        seconds: seconds,
        milliseconds: milliseconds);
  }

  validateField() {
    if (ref.read(updateTicketStartTravelController).selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please Select Date !!!'),
        ),
      );

      return 0;
    }

    if (ref.read(updateTicketStartTravelController).selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please Select Time !!!'),
        ),
      );

      return 0;
    }

    return 1;
  }

  String formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final DateTime dateTime =
        DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat.Hm().format(dateTime);
  }
}
