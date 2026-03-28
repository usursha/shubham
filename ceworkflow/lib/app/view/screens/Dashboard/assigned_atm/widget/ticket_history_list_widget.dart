import 'package:ceworkflow/app/models/dashboard_models/ticket_history_response_model.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/models/tab_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/ticket_details_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/ticket_details_history.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';
import '../../homeScreen/filter_assigned_atm_screen/uptime_assigned_atm_filter_screen.dart';
import '../atm_details/atm_detail_filter_screen.dart';

enum TicketTypeEnum { atmDetails, allTickets, all, cash, communication, hardware, supervisory, others}

class TicketHistoryListWidget extends StatefulWidget {
  bool showFilter;
  WidgetRef ref;
  TicketTypeEnum ticketTypeEnum;
  TicketHistoryListWidget(
      {super.key, required this.ref,required this.showFilter,required this.ticketTypeEnum});

  @override
  State<TicketHistoryListWidget> createState() =>
      _TicketHistoryListWidgetState();
}

class _TicketHistoryListWidgetState extends State<TicketHistoryListWidget> {
  int result = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    final lpc = widget.ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    //int selectedIndex = widget.ref.read(assignedAtmController).selectedSortBy;
    //widget.ref.read(assignedAtmController).selectedTab = result;

    return Container(
      color: Colors.white,
      child: widget.ref.read(assignedAtmController).isAtmHistoryLoading ?
      SizedBox(
        height: 20.h,
          child: Center(child: SmallCircularLoader()))
      : Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  widget.ref.read(assignedAtmController).ticketHistoryResponseModel!.data.tabData.map((val) {
                return tabWidget(
                    ref: widget.ref,
                    tabModel: val,
                    isActive: widget.ref.read(assignedAtmController).selectedTab == val.tabName);
              }).toList(),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          widget.showFilter ?
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text(
                '${widget.ref.read(assignedAtmController).selectedTab} (${widget.ref.read(assignedAtmController).selectedTabCount})',
                style: TextStyleWrapper.textStyle600(
                    fontSize: 16.sp, color: CeColors.valueColor),
              ),

              InkWell(
                onTap: () {
                  widget.ref.read(telemetryServiceController).collectEvent(CollectEvents(
                      screen: "ATM History Screen",
                      action: "Taped on Filter"
                  ));
                  Navigator.push(
                    NavigationService.navigatorKey.currentState!.context,
                    MaterialPageRoute(
                        builder: (context) => AtmDetailFilterScreen()),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0, top: 5, bottom: 5),
                  child:
                  Text(
                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsFilter, 'Filter')}',
                    style: TextStyleWrapper.textStyle500(
                        fontSize: 16.sp, color: Colors.redAccent),
                  )
                ),
              ),
            ],
          ) : const SizedBox(),

          widget.ref.read(assignedAtmController).filterTabList.length != 0
              ? ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: widget.ref.read(assignedAtmController).filterTabList.length ?? 0,
                  itemBuilder: (BuildContext context, int index) {
                    return getCustomTicketHistoryCard(widget.ref.read(assignedAtmController).filterTabList[index], lpc, dashboardScreenLtResponse);
                  },
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('No Data Found...',
                      style: TextStyleWrapper.textStyle400(fontSize: 16.sp)),
                ),
        ],
      ),
    );
  }

  Widget tabWidget({required TabData tabModel, required bool isActive, required WidgetRef ref}) {
    return InkWell(
      onTap: () {
        // if (widget.ticketTypeEnum == TicketTypeEnum.allTickets) {
        //   widget.ref.read(assignedAtmController).selectedAllTab = tabModel.tabName;
        //   widget.ref.watch(assignedAtmController).getAssignedAtmTicketHistory(tabModel.index.toString());
        // } else {
        //   widget.ref.read(assignedAtmController).selectedTab = tabModel.index;
        // }
        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "ATM Details Screen",
            action: "Taped on ${tabModel.tabName} tab"
        ));
        widget.ref.read(assignedAtmController).selectedTab = tabModel.tabName;
        widget.ref.read(assignedAtmController).filterTicketHistory(type: tabModel.tabName);
        widget.ref.read(assignedAtmController).notifyListeners();
        setState(() {});
      },
      child: Container(
        padding: EdgeInsets.all(8),
        margin: EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
            color: isActive
                ? CeColors.tabSelectedColor
                : CeColors.tabUnselectedColor,
            borderRadius: BorderRadius.all(Radius.circular(8))),
        child: Text(tabModel.tabName + "(${tabModel.tabCount})",
            style: TextStyleWrapper.textStyle500(
                fontSize: 16.sp,
                color: isActive ? AppColor.whiteColor : AppColor.blackColor)),
      ),
    );
  }




  Color getSideColor(Ticket ticket) {
    if (ticket.isUpdated == 1) {
      return Color(0xFF00A7DB);
    } else if (ticket.isTimedOut == 1) {
      return Color(0xFFFF0026);
    } else if (ticket.isTravelling == 1) {
      return Color(0xFF34C759);
    }

    return Color(0xFFD9D9D9);
  }

  Color getCardColor(Ticket ticket) {
    if (ticket.isUpdated == 1) {
      return Color(0xFFF5FCFA);
    } else if (ticket.isTimedOut == 1) {
      return Color(0xFFFFF9FA);
    } else if (ticket.isTravelling == 1) {
      return Color(0xFFF5FCFA);
    }

    return Colors.white;
  }

  Widget getCustomTicketHistoryCard(TicketData tabData, lpc, DashboardScreenLtResponse? dashboardScreenLtResponse) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const SizedBox(height: 10,),

        Text(
            tabData.date,
            maxLines: 3,
            style: TextStyleWrapper.textStyle600(
                fontSize: 16.sp, color: CeColors.valueColor)),

        const SizedBox(height: 10,),

        Column(
          children: tabData.data.map((ticket){
            return Container(
              margin: EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                border: Border.all(color: CeColors.borderColor),
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: Container(
                // margin: EdgeInsets.only(bottom: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  shape: BoxShape.rectangle,
                  border: Border(
                    top: BorderSide(
                      color: getSideColor(ticket),
                      width: 3
                    )
                  )
                ),
                child: Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(8),topRight: Radius.circular(8)),
                          // color: Colors.grey.shade200,
                          color: getCardColor(ticket),
                          shape: BoxShape.rectangle,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [

                            const SizedBox(height: 5,),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket Number')} :',
                                          style: TextStyleWrapper.textStyle400(
                                              fontSize: 16.sp, color: CeColors.titleColor)),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Expanded(
                                        child: GestureDetector(
                                          onLongPress: () async {
                                            await Clipboard.setData(
                                                ClipboardData(text: ticket.ticketNumber!));
                                          },
                                          onTap: () async {
                                            widget.ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                                screen: "ATM Details Screen",
                                                action: "Taped on List Card with ticket number ${ticket.ticketNumber!}"
                                            ));
                                            DialogUtils.showLoader(
                                                NavigationService.navigatorKey.currentState!.context);

                                            int? tempDT = await widget.ref
                                                .read(updateTicketDownTimeController)
                                                .getUpdateTicketDownTime(
                                                ticket.atmId!, ticket.ticketNumber!);

                                            await widget.ref
                                                .read(updateTicketDownTimeController)
                                                .getUpdateTicketDownTimeHistory(
                                                ticket.atmId!, ticket.ticketNumber!);

                                            if (tempDT == 1) {
                                              Navigator.of(NavigationService
                                                  .navigatorKey.currentState!.context)
                                                  .pop();
                                              Navigator.push(
                                                NavigationService.navigatorKey.currentState!.context,
                                                MaterialPageRoute(
                                                    builder: (context) => TicketDetailsWidgetScreen(
                                                        ticket.atmId!,
                                                        ticket.ticketNumber!)),
                                              );
                                            } else {
                                              Navigator.of(NavigationService
                                                  .navigatorKey.currentState!.context)
                                                  .pop();
                                            }
                                          },
                                          child: Text('${ticket.ticketNumber}',
                                              maxLines: 3,
                                              style: TextStyleWrapper.textStyle600(
                                                  fontSize: 16.sp, color: CeColors.valueColor)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 10,),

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
                                                '${ticket.downTime!}',
                                                maxLines: 2,
                                                style: TextStyleWrapper.textStyle600(color: Color(0XFFB1000E),fontSize: 14.sp),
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
                                        color: ticket.flagStatus == 0 ? Color(0xFFFAFAFA) : Color(0XFFFFEBEE),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(5),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(ticket.flagStatus == 0 ? 'assets/images/flag_unselect.svg' : 'assets/images/flag.svg'),

                                            SizedBox(width: 5,),

                                            Text(
                                              'Flagged',
                                              style: TextStyleWrapper.textStyle600(color: ticket.flagStatus == 0 ? Color(0xFFD9D9D9)  : Color(0XFFB1000E),fontSize: 14.sp),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                  ],
                                )
                              ],
                            ),
                            SizedBox(
                              height: 5,
                            ),

                            Row(
                              children: [
                                Expanded(
                                  child: getSubtitleColumn(
                                      "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardOwner, 'Owner')}",
                                      '${ticket.owner}'),
                                ),

                                Expanded(
                                  child: getSubtitleColumn(
                                      "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardVendor, 'Vendor')}",
                                      '${ticket.vendor}'),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),

                            getSubtitleRow(
                                "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSubCallType, 'Sub Call Type')} : ",
                                '${ticket.subcall}'),

                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          children: [
                            SizedBox(height: 10,),

                            getSubtitleRow(
                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardError, 'Error')} : ',
                                '${ticket.error}'),

                            SizedBox(height: 10,),

                            // Row(
                            //   children: [
                            //     Text(
                            //         '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardCreatedDate, 'Created Date')} :',
                            //         style: TextStyleWrapper.textStyle400(
                            //             fontSize: 16.sp, color: CeColors.titleColor)),
                            //     SizedBox(
                            //       width: 5,
                            //     ),
                            //     Expanded(
                            //       child: Text("${ticket.createdDate}",
                            //           style: TextStyleWrapper.textStyle500(
                            //               fontSize: 16.sp, color: CeColors.valueColor)),
                            //     ),
                            //   ],
                            // ),
                            //
                            // SizedBox(height: 10,),
                            //
                            // Row(
                            //   children: [
                            //     Text('Close Date & Time : ',
                            //         style: TextStyleWrapper.textStyle400(
                            //             fontSize: 16.sp, color: CeColors.titleColor)),
                            //     SizedBox(
                            //       width: 5,
                            //     ),
                            //     Expanded(
                            //       child: Text("${ticket.closeDate}",
                            //           style: TextStyleWrapper.textStyle500(
                            //               fontSize: 16.sp, color: CeColors.valueColor)),
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        )
      ],
    );
  }

  Widget getSubtitleRow(String key, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(key,
            style: TextStyleWrapper.textStyle400(
                color: CeColors.titleColor, fontSize: 16.sp)),
        Expanded(
          flex: 5,
          child: Text(value,
              maxLines: 10,
              style: TextStyleWrapper.textStyle500(
                  color: CeColors.valueColor, fontSize: 16.sp)),
        ),
      ],
    );
  }

  Widget getSubtitleColumn(String key, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(key,
            style: TextStyleWrapper.textStyle400(
                color: CeColors.titleColor, fontSize: 16.sp)),
        SizedBox(
          width: 10,
        ),
        Text(value,
            maxLines: 10,
            style: TextStyleWrapper.textStyle500(
                color: CeColors.valueColor, fontSize: 16.sp)),
      ],
    );
  }
}
