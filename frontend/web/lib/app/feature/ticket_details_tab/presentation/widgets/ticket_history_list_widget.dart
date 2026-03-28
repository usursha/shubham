import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/ticket_details_breakdown_screen.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_bloc.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_event.dart';

class TicketHistoryListWidget extends StatelessWidget {
  final TicketItem ticketItem;
  final BuildContext ctx;
  final String lastUpdatedDate;
  final String userId;
  final String ceName;
  const TicketHistoryListWidget(
      {super.key,
      required this.ticketItem,
      required this.ctx,
      this.lastUpdatedDate = '',
      this.userId = '',
      this.ceName = ''});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 11),
              child: SvgPicture.asset(
                  ticketItem.flagStatus == 1 ? "assets/images/flag_red.svg" : "assets/images/flag_grey.svg")),
          Container(
            width: 1000,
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
                              Clipboard.setData(ClipboardData(text: ticketItem.ticketNumber));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Copied to clipboard')),
                              );
                            },
                            onTap: () {
                              context.router
                                  .push(TicketDetailsBreakdownRoute(
                                isFromTicketDetails: false,
                                ticketNo: ticketItem.ticketNumber,
                                atmId: ticketItem.atmId,
                                enableFlagIcon: false,
                                valueData: "",
                                flagStatus: ticketItem.flagStatus,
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
                              //             isFromTicketDetails: false,
                              //             ticketNo: ticketItem.ticketNumber,
                              //             atmId: ticketItem.atmId,
                              //             enableFlagIcon: false,
                              //             valueData: "",
                              //             flagStatus: ticketItem.flagStatus))).then((value) {
                              //   ctx.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                              // });
                            },
                            child: Text(ticketItem.ticketNumber.isNotEmpty ? ticketItem.ticketNumber : "NA",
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
                        Text(ticketItem.ceName.toString().isNotEmpty ? ticketItem.ceName : "NA",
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
                        Text(ticketItem.owner.isNotEmpty ? ticketItem.owner : "NA",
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
                        Text(ticketItem.subcall.isNotEmpty ? ticketItem.subcall : "NA",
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
                        Text(ticketItem.error.isNotEmpty ? ticketItem.error : "NA",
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
                        Text(ticketItem.etaDateTime.isNotEmpty ? ticketItem.etaDateTime : "NA",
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
                        Text(ticketItem.vendor.isNotEmpty ? ticketItem.vendor : "NA",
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
                        Text("Date",
                            style: commonTextStyle(
                                fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                        Text(ticketItem.createdDate.isNotEmpty ? ticketItem.createdDate : "NA",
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
                        Text("Time",
                            style: commonTextStyle(
                                fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                        Text(ticketItem.createdTime.isNotEmpty ? ticketItem.createdTime : "NA",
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
                        Text("Duration",
                            style: commonTextStyle(
                                fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                        Text(ticketItem.downTime.isNotEmpty ? ticketItem.downTime : "NA",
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
                        Text("Resolution:",
                            style: commonTextStyle(
                                fontSize: 15, fontWeight: AppSize.fw400, textColor: ColorWrapper.greyColor)),
                        Text(
                            ticketItem.closeDate.isNotEmpty && ticketItem.closeTime.isNotEmpty
                                ? "${ticketItem.closeDate}, ${ticketItem.closeTime}"
                                : "NA",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: commonTextStyle(
                                fontSize: 15, fontWeight: AppSize.fw600, textColor: ColorWrapper.onLayerPrimary))
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
              width: 50,
              child: Center(
                child: InkWell(
                  onTap: () {
                    context.router
                        .push(TicketDetailsBreakdownRoute(
                      isFromTicketDetails: false,
                      ticketNo: ticketItem.ticketNumber,
                      atmId: ticketItem.atmId,
                      enableFlagIcon: false,
                      valueData: "",
                      flagStatus: ticketItem.flagStatus,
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
                    //             isFromTicketDetails: false,
                    //             enableFlagIcon: false,
                    //             ticketNo: ticketItem.ticketNumber ?? "",
                    //             atmId: ticketItem.atmId ?? "",
                    //             valueData: "",
                    //             flagStatus: ticketItem.flagStatus)));
                  },
                  child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.all(
                          Radius.circular(40),
                        ),
                      ),
                      child: Padding(
                          padding: const EdgeInsets.all(4), child: SvgPicture.asset('assets/images/arrow.svg'))),
                ),
              ))
        ],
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
}
