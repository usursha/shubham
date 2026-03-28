import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/utils.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/ticket_details_breakdown_screen.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_bloc.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_event.dart';

class RecentTicketListWidget extends StatelessWidget {
  final FlagedTicketData e;
  final String valueData;
  final BuildContext ctx;
  final String lastUpdatedDate;
  final String userId;
  final String ceName;

  const RecentTicketListWidget(
      {super.key,
      required this.e,
      required this.valueData,
      required this.ctx,
      required this.lastUpdatedDate,
      required this.userId,
      required this.ceName});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      margin: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Color(int.parse("${e.color.border}")),
      ),
      child: Container(
        margin: const EdgeInsets.only(left: 5),
        color: Color(int.parse("${e.color.fill}")).withOpacity(0.9),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // e.flagStatus == 1 ?
            // Container(
            //     margin: const EdgeInsets.only(left: 10, top: 16, bottom: 16),
            //     child: SvgPicture.asset("assets/images/flag_red.svg"))
            //     : Container(
            //     margin: const EdgeInsets.only(left: 10, top: 16, bottom: 16),
            //     child: SvgPicture.asset("assets/images/flag_grey.svg")),

            InkWell(
              onTap: () {
                context
                    .read<TicketDetailsTabBloc>()
                    .add(UpdateFlagEvent(isFlagged: e.flagStatus == 0 ? 1 : 0, ticketNo: e.ticketNumber));
              },
              child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 11),
                  child: SvgPicture.asset(
                      e.flagStatus == 1 ? "assets/images/flag_red.svg" : "assets/images/flag_grey.svg")),
            ),
            Container(
              width: 950,
              margin: const EdgeInsets.only(left: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      width: 200,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Ticket No.",
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                          Tooltip(
                            message: "double tap to copy",
                            textAlign: TextAlign.right,
                            preferBelow: false,
                            excludeFromSemantics: false,
                            verticalOffset: 10,
                            child: InkWell(
                              onDoubleTap: () {
                                Clipboard.setData(ClipboardData(text: e.ticketNumber));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Copied to clipboard')),
                                );
                              },
                              onTap: () {
                                context.router
                                    .push(TicketDetailsBreakdownRoute(
                                  isFromTicketDetails: true,
                                  ticketNo: e.ticketNumber ?? "",
                                  atmId: e.atmId ?? "",
                                  valueData: valueData,
                                  flagStatus: e.flagStatus,
                                  userId: userId,
                                  lastUpdatedDate: lastUpdatedDate,
                                  ceName: ceName,
                                ))
                                    .then((value) {
                                  ctx.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                                });
                                // Navigator.push(
                                //     context,
                                //     MaterialPageRoute(
                                //         builder: (context) => TicketDetailsBreakdownScreen(
                                //             isFromTicketDetails: true,
                                //             ticketNo: e.ticketNumber ?? "",
                                //             atmId: e.atmId ?? "",
                                //             valueData: valueData,
                                //             flagStatus: e.flagStatus))).then((value) {
                                //   ctx.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                                // });
                              },
                              child: Text(e.ticketNumber.isNotEmpty ? e.ticketNumber : "NA",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: commonTextStyle(
                                      fontSize: 15, fontWeight: AppSize.fw600, textColor: ColorWrapper.onLayerPrimary)),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: 150,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("CE Name",
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                          Text(e.ceName.toString().isNotEmpty ? e.ceName : "NA",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw600, textColor: ColorWrapper.onLayerPrimary))
                        ],
                      ),
                    ),
                    Container(
                      width: 150,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Owner",
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                          Text(e.owner.isNotEmpty ? e.owner : "NA",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw600, textColor: ColorWrapper.onLayerPrimary))
                        ],
                      ),
                    ),
                    Container(
                      width: 120,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Sub Call Type",
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                          Text(e.subcall.isNotEmpty ? e.subcall : "NA",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw600, textColor: ColorWrapper.onLayerPrimary))
                        ],
                      ),
                    ),
                    Container(
                      width: 200,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Error",
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                          Text(e.error.isNotEmpty ? e.error : "NA",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw600, textColor: ColorWrapper.onLayerPrimary))
                        ],
                      ),
                    ),
                    Container(
                      width: 200,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Latest ETA Resolution",
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                          Text(e.etaDateTime.isNotEmpty ? e.etaDateTime : "NA",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw600, textColor: ColorWrapper.onLayerPrimary))
                        ],
                      ),
                    ),
                    Container(
                      width: 120,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Vendor",
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                          Text(e.vendor.isNotEmpty ? e.vendor : "NA",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw600, textColor: ColorWrapper.onLayerPrimary))
                        ],
                      ),
                    ),
                    Container(
                      width: 300,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("ETA for Travel",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: commonTextStyle(
                                  fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                          //Utils.etaForTravel(travelEta: e.travelEta == null || e.travelEta == 0 ? ""  : e.travelEta.toString(), travelTime: e.travelTime ?? "")
                          Utils.naWidget()
                          // Text(
                          //
                          //     e.travelEta != null
                          //         ? e.travelEta
                          //         .toString()
                          //         : "NA",
                          //     maxLines: 1,
                          //     overflow: TextOverflow.ellipsis,
                          //     style: commonTextStyle(
                          //         fontSize: 15,
                          //         fontWeight:
                          //         AppSize.fw600,
                          //         textColor:
                          //         ColorWrapper
                          //             .onLayerPrimary))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
                width: 100,
                height: 50,
                margin: const EdgeInsets.only(right: 10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                          color: Color(0xFFFFEBEE), borderRadius: BorderRadius.all(Radius.circular(4))),
                      child: Column(
                        children: [
                          SvgPicture.asset("assets/images/eta_clock.svg"),
                          Tooltip(
                            message: e.downTime,
                            textAlign: TextAlign.right,
                            preferBelow: false,
                            excludeFromSemantics: false,
                            verticalOffset: 10,
                            child: Text(
                              e.downTime,
                              maxLines: 1,
                              style: TextStyleWrapper.textStyle400(fontSize: 12, color: const Color(0xFFB1000E)),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    InkWell(
                      onTap: () {
                        context.router
                            .push(TicketDetailsBreakdownRoute(
                          isFromTicketDetails: true,
                          ticketNo: e.ticketNumber ?? "",
                          atmId: e.atmId ?? "",
                          valueData: valueData,
                          flagStatus: e.flagStatus,
                          userId: userId,
                          lastUpdatedDate: lastUpdatedDate,
                          ceName: ceName,
                        ))
                            .then((value) {
                          ctx.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                        });

                        // Navigator.push(
                        //         context,
                        //         MaterialPageRoute(
                        //             builder: (context) =>
                        //                 TicketDetailsBreakdownScreen(
                        //                     isFromTicketDetails: true,
                        //                     ticketNo: e.ticketNumber ?? "",
                        //                     atmId: e.atmId ?? "",
                        //                     valueData: valueData,
                        //                     flagStatus: e.flagStatus)))
                        //     .then((value) {
                        //   ctx
                        //       .read<TicketDetailsTabBloc>()
                        //       .add(LoadRecentTicketsEvent());
                        // });
                      },
                      child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.all(
                              Radius.circular(40),
                            ),
                          ),
                          child:
                              Padding(padding: EdgeInsets.all(4), child: SvgPicture.asset('assets/images/arrow.svg'))),
                    ),
                  ],
                ))
          ],
        ),
      ),
    );
  }

  TextStyle commonTextStyle({required double fontSize, required FontWeight fontWeight, required Color textColor}) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: -0.4,
      color: textColor,
    );
  }

  etaForTravel({required String travelEta, required String travelTime}) {
    String formattedTime = ""; // Example datetime string

    try {
      DateTime dateTime = DateTime.parse(travelTime);

      formattedTime = DateFormat('hh:mm a').format(dateTime);
    } catch (e) {
      formattedTime = "";

      print("Error: ${e.toString()}");
    }
    return Text.rich(
      TextSpan(children: [
        if (travelEta.isEmpty && travelTime.isEmpty)
          TextSpan(
            text: "N/A",
            style: listValueStyle(),
          )
        else ...[
          TextSpan(
            text: "Started @ ",
            style: listValueStyle(),
          ),
          TextSpan(
            text: formattedTime.isEmpty ? "N/A" : formattedTime,
            style: listValueStyle(color: ColorWrapper.primaryColor),
          ),
          TextSpan(
            text: " Duration: ",
            style: listValueStyle(),
          ),
          TextSpan(
            text: travelEta.isEmpty ? "N/A" : "$travelEta hrs",
            style: listValueStyle(color: ColorWrapper.primaryColor),
          ),
        ],
      ]),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }

  TextStyle listValueStyle({Color? color}) {
    return GoogleFonts.lato(
      fontSize: 15.px,
      fontWeight: AppSize.fw600,
      letterSpacing: -0.4.px,
      color: color ?? ColorWrapper.onLayerPrimary,
      // color: Color(0XFF2D2D2D),
    );
  }
}
