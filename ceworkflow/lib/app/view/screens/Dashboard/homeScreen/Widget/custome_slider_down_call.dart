import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/atm_details_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/ticket_details_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/start_travel/start_travel_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_down_call_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class CustomSliderWidget extends ConsumerStatefulWidget {
  DownCallListElement? downCallListElement;
  WidgetRef? ref;
  bool isEnableSlide;
  bool isTimeout;
  CustomSliderWidget({super.key, this.downCallListElement, this.ref, this.isEnableSlide = false, this.isTimeout = false});

  @override
  ConsumerState<CustomSliderWidget> createState() =>
      _CustomeSliderWidgettate();
}

class _CustomeSliderWidgettate extends ConsumerState<CustomSliderWidget> {
  late final controller = SlidableController(Scaffold.of(context));

  @override
  Widget build(BuildContext context) {
    final dashboardScreenLtResponse = widget.ref!.watch(languageProvider).dashboardScreenLtResponse;
    int? tempDT;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: CeColors.borderColor
          )
        )
      ),
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Slidable(
        enabled: widget.isEnableSlide,
        // controller: controller,
          useTextDirection: false,
          endActionPane: ActionPane(
            motion: ScrollMotion(),
            extentRatio: 0.8,
            children: [
              SlidableAction(
                onPressed: (context) async => {
                  ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "HomeScreen",
                      action: "Taped on update ticket in slide action"
                  )),
                  DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context),

                  tempDT = await widget.ref!.read(updateTicketDownTimeController).getUpdateTicketDownTime(widget.downCallListElement!.atmId!, widget.downCallListElement!.ticketNumber!),


                  ref.watch(updateTicketDownTimeController).selectedCategory = widget.downCallListElement!.owner ?? "",
                  ref.watch(updateTicketDownTimeController).notifyListeners(),
                  //
                  // if(ref.read(updateTicketDownTimeController).selectedCategory!.isEmpty)
                  // {
                  //   ref.read(updateTicketDownTimeController).selectedCategory = null,
                  // },
                  //
                  // if(ref.read(updateTicketDownTimeController).selectedSubCallType!.isEmpty)
                  // {
                  //   ref.read(updateTicketDownTimeController).selectedSubCallType = null,
                  // },


                  await widget.ref!.watch(updateTicketDownTimeController).getUTRemarkBroadCategory(
                      subCallType: widget.downCallListElement!.subcall ?? "",
                      ticketNumber: widget.downCallListElement!.ticketNumber ?? "",
                      atmID: widget.downCallListElement!.atmId ?? ""),

                  await widget.ref!.watch(updateTicketDownTimeController).getUTRemarkSubCallType(broadCategory: widget.downCallListElement!.owner ?? "",subCallType: widget.downCallListElement!.subcall ?? ""),

                  await widget.ref!.watch(updateTicketDownTimeController).getUTRemarkCustomer(broadCategory: widget.downCallListElement!.owner ?? "", subCallType: widget.downCallListElement!.subcall ?? ""),
                  ref.watch(updateTicketDownTimeController).selectedSubCallType = widget.downCallListElement!.subcall,
                  ref.watch(updateTicketDownTimeController).notifyListeners(),

                  if(tempDT == 1)
                    {
                      ref.watch(updateTicketDownTimeController).updateEnable = widget.downCallListElement!.updateEnable ?? true,
                      ref.watch(updateTicketDownTimeController).enableETA = false,
                      ref.watch(updateTicketDownTimeController).notifyListeners(),
                          Navigator.of(NavigationService
                              .navigatorKey.currentState!.context)
                          .pop(),
                      Navigator.push(
                        NavigationService
                            .navigatorKey.currentState!.context,
                        MaterialPageRoute(
                            builder: (context) =>
                                UpdateTicketDownCallScreen()),
                      )
                    }
                  else
                    {
                      Navigator.of(NavigationService
                              .navigatorKey.currentState!.context)
                          .pop(),
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.red,
                          content:
                              Text('Something went wrong ,Try again !!!!'),
                        ),
                      ),
                    }
                },
                backgroundColor: Color(0xFFCEEDF7),
                foregroundColor: Color(0XFF00A7DB),
                icon: Icons.update,
                label: '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUpdateTicket!.replaceAll(' ', '\n'), 'Update\nTicket')}',
              ),
              SlidableAction(
                onPressed: (context) => {
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                screen: "HomeScreen",
                action: "Taped on start travel in slide action"
                )),
                  checkTap(),
                },
                backgroundColor: Color(0XFFCFEFE6),
                foregroundColor: Color(0XFF38B695),
                icon: FontAwesomeIcons.dharmachakra,
                label:
                    '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardStartTravel!.replaceAll(' ', '\n'), 'Start\nTravel')}',
              ),
            ],
          ),
          child: Container(
            padding: EdgeInsets.only(left: 2),
            decoration: BoxDecoration(
              color: getSideColor(widget.downCallListElement!),
              shape: BoxShape.rectangle,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: getCardColor(widget.downCallListElement!),
                shape: BoxShape.rectangle,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber  , 'Ticket no')} ',
                                          style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                        ),
                                        GestureDetector(
                                          onLongPress: () async
                                          {

                                            await Clipboard.setData(ClipboardData(text: widget.downCallListElement!.ticketNumber!));
                                          },
                                          child: Text(
                                            '${widget.downCallListElement!.ticketNumber}'.toUpperCase(),
                                            maxLines: 2,
                                            style: TextStyleWrapper.textStyle600(color: CeColors.highLightTextColor,fontSize: 15.sp),
                                          ),
                                        ),


                                      ],
                                    ),
                                  ),

                                  SizedBox(
                                    width: 6,
                                  ),

                                  widget.isTimeout ?
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [

                                        Text(
                                          'Overdue',
                                          style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                        ),
                                        Text(
                                          '${widget.downCallListElement!.etaTimeout}'.toUpperCase(),
                                          maxLines: 3,
                                          style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                        ),
                                      ],
                                    ),
                                  ) :
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [

                                        Text(
                                          '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardLatestETA, 'Latest ETA')}',
                                          style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                        ),
                                        Text(
                                          '${widget.downCallListElement!.etaDateTime}'.toUpperCase(),
                                          maxLines: 3,
                                          style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                        ),
                                      ],
                                    ),
                                  )


                                ],
                              ),
                              SizedBox(
                                height: 6,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}',
                                            style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                          ),
                                          Text(
                                            '${widget.downCallListElement!.bank}'.toUpperCase(),
                                            maxLines: 1,
                                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                          ),
                                          SizedBox(
                                            height: 6,
                                          ),
                                          Text(
                                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardOwner, 'Owner')}',
                                            style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                          ),
                                          Text(
                                            '${widget.downCallListElement!.owner}'.toUpperCase(),
                                            maxLines: 1,
                                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                          ),


                                          SizedBox(
                                            height: 6,
                                          ),

                                        ],
                                      )),
                                  Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [

                                          Text(
                                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmId, 'ATM Id')}',
                                            style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                          ),
                                          GestureDetector(
                                            onLongPress: () async
                                            {
                                              ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                  screen: "HomeScreen",
                                                  action: "Taped on atmId under down call tab while copping"
                                              ));
                                              await Clipboard.setData(ClipboardData(text: widget.downCallListElement!.atmId!));
                                            },
                                            onTap: () async
                                            {
                                              ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                  screen: "HomeScreen",
                                                  action: "Taped on atmId under down call tab"
                                              ));

                                              DialogUtils.showLoader(
                                                  NavigationService.navigatorKey.currentState!.context);
                                              int? tempDT = await ref
                                                  .read(assignedAtmController)
                                                  .getAssignedAtmDetails(widget.downCallListElement!.atmId!);

                                              await ref
                                                  .read(assignedAtmController)
                                                  .getAssignedAtmTicketHistory(widget.downCallListElement!.atmId!);

                                              if (tempDT == 1) {
                                                Navigator.of(NavigationService.navigatorKey.currentState!.context)
                                                    .pop();
                                                Navigator.push(
                                                  NavigationService.navigatorKey.currentState!.context,
                                                  MaterialPageRoute(builder: (context) => AtmDetailsScreen()),
                                                );
                                              } else {
                                                Navigator.of(NavigationService.navigatorKey.currentState!.context)
                                                    .pop();

                                                DialogUtils.showCustomError(
                                                    NavigationService.navigatorKey.currentContext!,
                                                    'Details not found',
                                                    '');
                                              }
                                            },
                                            child: Text(
                                              '${widget.downCallListElement!.siteName}'.toUpperCase(),
                                              style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 6,
                                          ),

                                          Text(
                                            '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardVendor, 'Vendor')}',
                                            style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                          ),
                                          Text(
                                            '${widget.downCallListElement!.vendor}'.toUpperCase(),
                                            maxLines: 1,
                                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                          ),
                                        ],
                                      )),
                                ],
                              ),

                              SizedBox(
                                height: 6,
                              ),
                            ],
                          ),
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              width: 100,
                              height: 30,
                              decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(5)),
                                  color: Color(0XFFFFEBEE)),
                              child: Padding(
                                padding: const EdgeInsets.all(5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset('assets/images/time_left.svg'),
                                    SizedBox(width: 5,),
                                    Flexible(
                                      child: Text(
                                        '${widget.downCallListElement!.downTime!}',
                                        maxLines: 2,
                                        style: TextStyleWrapper.textStyle600(color: Color(0XFFB1000E),fontSize: 15.sp),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: 8,),

                            Container(
                              width: 100,
                              height: 30,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(5)),
                                color: widget.downCallListElement!.flagStatus == 0 ? Color(0xFFFAFAFA) : Color(0XFFFFEBEE),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(widget.downCallListElement!.flagStatus == 0 ? 'assets/images/flag_unselect.svg' : 'assets/images/flag.svg'),

                                    SizedBox(width: 5,),

                                    Text(
                                      'Flagged',
                                      style: TextStyleWrapper.textStyle600(color: widget.downCallListElement!.flagStatus == 0 ? Color(0xFFD9D9D9)  : Color(0XFFB1000E),fontSize: 15.sp),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          ],
                        )
                      ],
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSubCallType, 'Sub Call Type')} :',
                          style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                        ),
                        Expanded(
                          child: Text(
                            ' ${widget.downCallListElement!.subcall}'.toUpperCase(),
                            maxLines: 1,
                            style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 1.h,
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardError, 'Error')} :',
                          style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                        ),
                        Expanded(
                          child: Text(
                            ' ${widget.downCallListElement!.error}',
                            style: TextStyleWrapper.textStyle400(color: CeColors.valueColor,fontSize: 15.sp),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )),
    );
  }

  checkTap() async {
    try {
      int? tempDT = await widget.ref!
          .read(homeScreenController)
          .getGlobalTravelStatus(widget.ref!);

      if (tempDT == -1) {
        DialogUtils.showCustomError(
            NavigationService.navigatorKey.currentContext!,
            'Something went wrong',
            '');

        return;
      }

      if ((widget.downCallListElement!.isTravelling! == 1 && tempDT == 1) ||
          (widget.downCallListElement!.isTravelling! == 0 && tempDT == 0)) {
        Navigator.push(
          NavigationService.navigatorKey.currentState!.context,
          MaterialPageRoute(
              builder: (context) => StartTravelScreen(
                    downCallListElement: widget.downCallListElement,
                    atmId: widget.downCallListElement?.atmId!,
                    ticketNumber: widget.downCallListElement?.ticketNumber!,
                  )),
        );
      } else {
        DialogUtils.showCustomError(
            NavigationService.navigatorKey.currentContext!,
            'Work in progress for other ticket',
            '');
      }
    } catch (e) {
      DialogUtils.showCustomError(
          NavigationService.navigatorKey.currentContext!,
          'There was an error ',
          '');
    }
  }

  Color getSideColor(DownCallListElement ticket) {
    if (ticket.isTravelling == 1) {
      return Color(0xFF34C759);
    } else if (ticket.isUpdated == 1) {
      return Color(0xFF00A7DB);
    } else if (ticket.isTimedOut == 1) {
      return Color(0xFFFF0026);
    }

    return Colors.white;
  }

  Color getCardColor(DownCallListElement ticket) {
    if (ticket.isTravelling == 1) {
      return Color(0xFFF5FCFA);
    }else if (ticket.isUpdated == 1) {
      return Color(0xFFF5FCFA);
    } else if (ticket.isTimedOut == 1) {
      return Color(0xFFFFF9FA);
    }

    return Colors.white;
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }

  String formatDate(String dateStr) {
    if (dateStr.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateStr);
      DateFormat formatter = DateFormat('dd/MM/yyyy HH:mm');
      return formatter.format(dateTime);
    }

    return "";
  }

  String formatDate2(String dateStr) {
    if (dateStr.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateStr);
      DateFormat formatter = DateFormat('dd MM yyyy HH:mm');
      return formatter.format(dateTime);
    }

    return "";
  }
}
