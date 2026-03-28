import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/ticket_details_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/start_travel/start_travel_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_down_call_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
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

class CustomeSliderUpdatedWidget extends ConsumerStatefulWidget {
  DownCallListElement? downCallListElement;
  WidgetRef? ref;
  CustomeSliderUpdatedWidget({super.key, this.downCallListElement, this.ref});

  @override
  _CustomeSliderUpdatedWidgetSttate createState() =>
      _CustomeSliderUpdatedWidgetSttate();
}

class _CustomeSliderUpdatedWidgetSttate
    extends ConsumerState<CustomeSliderUpdatedWidget> {
  late final controller = SlidableController(Scaffold.of(context));

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    int? tempDT;
    return GestureDetector(
      onTap: () async {
        // final isClosed = controller.actionPaneType.value ==
        //     ActionPaneType.none; // you can use this to check if its closed
        // if (isClosed) {
        //   // use this to open it
        //   controller.openEndActionPane(
        //     curve: Curves.decelerate,
        //   );
        // } else {
        //   // if you want to close the ActionPane
        //   controller.close();
        // }

        DialogUtils.showLoader(
            NavigationService.navigatorKey.currentState!.context);
        tempDT = await widget.ref!
            .read(updateTicketDownTimeController)
            .getUpdateTicketDownTime(widget.downCallListElement!.atmId!,
                widget.downCallListElement!.ticketNumber!);

        if (tempDT == 1) {
          Navigator.of(NavigationService.navigatorKey.currentState!.context)
              .pop();
          Navigator.push(
            NavigationService.navigatorKey.currentState!.context,
            MaterialPageRoute(
                builder: (context) => TicketDetailsWidgetScreen(
                    widget.downCallListElement!.atmId!,
                    widget.downCallListElement!.ticketNumber!)),
          );
        } else {
          Navigator.of(NavigationService.navigatorKey.currentState!.context)
              .pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text('Something went wrong ,Try again !!!!'),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: widget.downCallListElement!.isTravelling == 1
              ? Color(0xFF34C759)
              : Color(0xFF00A7DB),
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(3)),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Container(
            color: widget.downCallListElement!.isTravelling == 1
                ? Color(0xFFF5FCFA)
                : Color(0xFFEBF8FC),
            child: Slidable(
                controller: controller,
                useTextDirection: false,
                endActionPane: ActionPane(
                  motion: ScrollMotion(),
                  extentRatio: 0.60,
                  children: [
                    SlidableAction(
                      onPressed: (context) async => {
                        DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context),

                        tempDT = await widget.ref!.read(updateTicketDownTimeController).getUpdateTicketDownTime(widget.downCallListElement!.atmId!, widget.downCallListElement!.ticketNumber!),

                        await widget.ref!.read(updateTicketDownTimeController).getUTRemarkBroadCategory(
                            subCallType: widget.downCallListElement!.subcall!,
                        ticketNumber: widget.downCallListElement!.ticketNumber!,
                        atmID: widget.downCallListElement!.atmId!),

                        await widget.ref!.read(updateTicketDownTimeController).getUTRemarkSubCallType(broadCategory: widget.downCallListElement!.owner!,subCallType: widget.downCallListElement!.subcall ?? ""),

                        await widget.ref!.read(updateTicketDownTimeController).getUTRemarkCustomer(broadCategory: widget.downCallListElement!.owner!,subCallType: widget.downCallListElement!.subcall!),

                        ref.read(updateTicketDownTimeController).selectedCategory == widget.downCallListElement!.owner ?? "",
                        ref.read(updateTicketDownTimeController).selectedSubCallType = widget.downCallListElement!.subcall,
                        ref.read(updateTicketDownTimeController).notifyListeners(),

                        if (tempDT == 1)
                          {
                            ref.watch(updateTicketDownTimeController).updateEnable = widget.downCallListElement!.updateEnable ?? true,
                            ref.watch(updateTicketDownTimeController).enableETA = true,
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
                      label:
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUpdateTicket!.replaceAll(' ', '\n'), 'Update\nTicket')}',
                    ),
                    SlidableAction(
                      onPressed: (context) => {
                        checkTap()
                        // Navigator.push(
                        //   NavigationService.navigatorKey.currentState!.context,
                        //   MaterialPageRoute(
                        //       builder: (context) => StartTravelScreen(
                        //           downCallListElement:
                        //               widget.downCallListElement)),
                        // )
                      },
                      backgroundColor: Color(0XFFCFEFE6),
                      foregroundColor: Color(0XFF38B695),
                      icon: FontAwesomeIcons.dharmachakra,
                      label:
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardStartTravel!.replaceAll(' ', '\n'), 'Start\nTravel')}',
                    ),
                  ],
                ),
                child: Container(
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Padding(
                      padding: const EdgeInsets.only(left: 21),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket no')}. : ',
                                style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                              ),
                              GestureDetector(
                                onLongPress: () async
                                {
                                  await Clipboard.setData(ClipboardData(text: widget.downCallListElement!.ticketNumber ?? "No Data found"));
                                },
                                child: Text(
                                  '${widget.downCallListElement!.ticketNumber}',
                                  style: TextStyleWrapper.textStyle600(color: CeColors.redColor,fontSize: 16.sp),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 4,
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
                                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}',
                                    style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                  ),
                                  Text(
                                    '${widget.downCallListElement!.bank}',
                                    style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                  ),
                                  SizedBox(
                                    height: 6,
                                  ),
                                  Text(
                                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardOwner, 'Owner')}',
                                    style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                  ),
                                  Text(
                                    '${widget.downCallListElement!.owner}',
                                    style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                  ),
                                ],
                              )),
                              Expanded(
                                  child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardSiteName, 'Site Name')}',
                                    style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                  ),
                                  Text(
                                    '${widget.downCallListElement!.siteName}',
                                    style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                  ),
                                  SizedBox(
                                    height: 6,
                                  ),
                                  Text(
                                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardVendor, 'Vendor')}',
                                    style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                                  ),
                                  Text(
                                    '${widget.downCallListElement!.vendor}',
                                    style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                  ),
                                ],
                              )),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardError, 'Error')} :',
                                style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                              ),
                              Expanded(
                                child: Text(
                                  ' ${widget.downCallListElement!.error}',
                                  style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardEta, 'Eta')} :',
                                style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
                              ),
                              Expanded(
                                child: Text(
                                  // formatDate('${widget.downCallListElement?.etaDateTime ?? ""}'),
                                  widget.downCallListElement?.etaDateTime ?? "",
                                  style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)),
                                color: Color(0XFFFF0026).withOpacity(0.2)),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Column(
                                children: [
                                  SvgPicture.asset('assets/images/time_left.svg'),
                                  Text(
                                    '${widget.downCallListElement!.downTime!}',
                                    style: TextStyleWrapper.textStyle600(color: Color(0XFFB1000E),fontSize: 15.sp),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
          ),
        ),
      ),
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

  String formatDate(String dateStr) {
    if (dateStr.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateStr);
      DateFormat formatter = DateFormat('dd/MM/yyyy HH:mm');
      return formatter.format(dateTime);
    }

    return "";
  }
}
