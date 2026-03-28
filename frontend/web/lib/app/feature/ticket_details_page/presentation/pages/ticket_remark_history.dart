import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/ticket_details_widget.dart';

@RoutePage(name: "TicketRemarkHistoryRoute")
class TicketRemarkHistory extends StatefulWidget {
  final String ticketNo;
  final String atmId;

  const TicketRemarkHistory({super.key, this.ticketNo = "", this.atmId = ""});

  @override
  State<TicketRemarkHistory> createState() => _TicketRemarkHistoryState();
}

class _TicketRemarkHistoryState extends State<TicketRemarkHistory> {
  late TicketDetailsBloc ticketDetailsBloc;
  String ticketNo = "", atmId = "";

  @override
  void initState() {
    print("Remark InIt");
    ticketDetailsBloc = TicketDetailsBloc(
        ticketRemarkHistoryUc: serviceLocator(),
        allocationUc: serviceLocator(),
        broadCategoryUc: serviceLocator(),
        subCallTypeUc: serviceLocator(),
        commentETAByCmUc: serviceLocator(),
        customerRemarkUc: serviceLocator(),
        atmLocationDetailsUc: serviceLocator(),
        galleryUc: serviceLocator(),
        ticketDetailsUc: serviceLocator(),
        ticketDetailsDownTimeUc: serviceLocator(),
        mtdUptimeUc: serviceLocator());
    saveTicketData();
    super.initState();
  }

  saveTicketData() async {
    if (widget.ticketNo.isNotEmpty && widget.atmId.isNotEmpty) {
      SharedPrefUtils.saveString("ticket_details_ticket_no", widget.ticketNo);
      SharedPrefUtils.saveString("ticket_details_atm_no", widget.atmId);
      ticketNo = widget.ticketNo;
      atmId = widget.atmId;
    } else {
      ticketNo =
          await SharedPrefUtils.getString("ticket_details_ticket_no") ?? "";
      atmId = await SharedPrefUtils.getString("ticket_details_atm_no") ?? "";
    }

    ticketDetailsBloc
      ..add(LoadTicketDetailsEvent(
          ticketNo: ticketNo, atmId: atmId, loadBroadCategory: false))
      ..add(LoadRemarkHistoryEvent(atmNo: atmId, ticketNo: ticketNo));
  }

  @override
  Widget build(BuildContext context) {
    Future<void> loadMore() async {
      ticketDetailsBloc
          .add(AppendRemarkHistoryEvent(atmNo: atmId, ticketNo: ticketNo));
    }

    return ResponsiveSizer(
      context: context,
      builder: (p0, p1, p2) {
        return Scaffold(
          backgroundColor: ColorWrapper.backgroundColor,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 16, right: 44, top: 24, bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      context.router.navigate(const IndexOfTicketsRoute());
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Index of Tickets",
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 14, color: const Color(0xFF8E8E8E)),
                        ),
                        const Gap(8),
                        SvgPicture.asset("assets/images/caret_right.svg"),
                      ],
                    ),
                  ),
                  const Gap(16),
                  Text(
                    "Remark History",
                    style: TextStyleWrapper.textStyle600(
                        fontSize: 20, color: ColorWrapper.onLayerPrimary),
                  ),
                  const Gap(4),
                  Text(
                    "Monitor ticket progress, assess resolution timelines, and support team accountability.",
                    style: TextStyleWrapper.textStyle400(
                        fontSize: 15, color: ColorWrapper.onLayerSecondary),
                  ),
                  const Gap(16),
                  TicketDetailsWidget(
                    ticketDetailsBloc: ticketDetailsBloc,
                  ),
                  const Gap(16),
                  Text(
                    "All Remarks",
                    style: TextStyleWrapper.textStyle600(
                        fontSize: 16, color: ColorWrapper.onLayerPrimary),
                  ),
                  const Gap(16),
                  BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
                    bloc: ticketDetailsBloc,
                    builder: (context, state) {
                      print(
                          "state.remarkHistoryStatus ${state.remarkHistoryStatus}");
                      if (state.remarkHistoryStatus.isLoading ||
                          state.remarkHistoryStatus.isInitial) {
                        return const SizedBox(
                            height: 500,
                            child: Center(child: SmallCircularLoader()));
                      }

                      if (state.remarkHistoryStatus.isError) {
                        return SizedBox(
                            height: 100,
                            child: Center(
                                child: Text(
                              state.errorMsg,
                              maxLines: 10,
                            )));
                      }

                      if (state.remarkHistoryStatus.isSuccess) {
                        return SizedBox(
                          // height: 100.h - 290,
                          width: 100.w,
                          child: state.remarkHistoryList!.isEmpty
                              ? const NoDataFoundWidget()
                              : SingleChildScrollView(
                                  // controller: _innerController,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: state.remarkHistoryList!
                                            .map((item) {
                                          return Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.date ?? "",
                                                style: TextStyleWrapper
                                                    .textStyle600(
                                                        fontSize: 16,
                                                        color: ColorWrapper
                                                            .onLayerPrimary),
                                              ),
                                              const Gap(8),
                                              Wrap(
                                                alignment:
                                                    WrapAlignment.spaceBetween,
                                                children:
                                                    item.data.map((ticket) {
                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            bottom: 8),
                                                    child: Container(
                                                      width: 100.w,
                                                      padding:
                                                          const EdgeInsets.all(
                                                              16),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      child: Column(
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            children: [
                                                              SizedBox(
                                                                width: 30.w,
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 82,
                                                                      child:
                                                                          Text(
                                                                        "Owner",
                                                                        style: TextStyleWrapper.textStyle400(
                                                                            fontSize:
                                                                                14,
                                                                            color:
                                                                                ColorWrapper.onLayerTertiary),
                                                                      ),
                                                                    ),
                                                                    const Gap(
                                                                        4),
                                                                    SizedBox(
                                                                      child:
                                                                          Text(
                                                                        ":",
                                                                        style: TextStyleWrapper.textStyle400(
                                                                            fontSize:
                                                                                14,
                                                                            color:
                                                                                ColorWrapper.onLayerTertiary),
                                                                      ),
                                                                    ),
                                                                    const Gap(
                                                                        4),
                                                                    Text(
                                                                      ticket.owner ??
                                                                          "",
                                                                      style: TextStyleWrapper.textStyle600(
                                                                          fontSize:
                                                                              14,
                                                                          color:
                                                                              ColorWrapper.onLayerPrimary),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 30.w,
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 82,
                                                                      child:
                                                                          Text(
                                                                        "Vendor",
                                                                        style: TextStyleWrapper.textStyle400(
                                                                            fontSize:
                                                                                14,
                                                                            color:
                                                                                ColorWrapper.onLayerTertiary),
                                                                      ),
                                                                    ),
                                                                    const Gap(
                                                                        4),
                                                                    SizedBox(
                                                                      child:
                                                                          Text(
                                                                        ":",
                                                                        style: TextStyleWrapper.textStyle400(
                                                                            fontSize:
                                                                                14,
                                                                            color:
                                                                                ColorWrapper.onLayerTertiary),
                                                                      ),
                                                                    ),
                                                                    const Gap(
                                                                        4),
                                                                    Text(
                                                                      ticket.vendor ??
                                                                          "",
                                                                      style: TextStyleWrapper.textStyle600(
                                                                          fontSize:
                                                                              14,
                                                                          color:
                                                                              ColorWrapper.onLayerPrimary),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 30.w,
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    SizedBox(
                                                                      width: 82,
                                                                      child:
                                                                          Text(
                                                                        "Sub Call Type",
                                                                        style: TextStyleWrapper.textStyle400(
                                                                            fontSize:
                                                                                14,
                                                                            color:
                                                                                ColorWrapper.onLayerTertiary),
                                                                      ),
                                                                    ),
                                                                    const Gap(
                                                                        4),
                                                                    SizedBox(
                                                                      child:
                                                                          Text(
                                                                        ":",
                                                                        style: TextStyleWrapper.textStyle400(
                                                                            fontSize:
                                                                                14,
                                                                            color:
                                                                                ColorWrapper.onLayerTertiary),
                                                                      ),
                                                                    ),
                                                                    const Gap(
                                                                        4),
                                                                    Text(
                                                                      ticket.subcallType ??
                                                                          "",
                                                                      style: TextStyleWrapper.textStyle600(
                                                                          fontSize:
                                                                              14,
                                                                          color:
                                                                              ColorWrapper.onLayerPrimary),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          const Gap(8),
                                                          SizedBox(
                                                            width: 100.w,
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                SizedBox(
                                                                  width: 82,
                                                                  child: Text(
                                                                    "Remark",
                                                                    style: TextStyleWrapper.textStyle400(
                                                                        fontSize:
                                                                            14,
                                                                        color: ColorWrapper
                                                                            .onLayerTertiary),
                                                                  ),
                                                                ),
                                                                const Gap(4),
                                                                SizedBox(
                                                                  child: Text(
                                                                    ":",
                                                                    style: TextStyleWrapper.textStyle400(
                                                                        fontSize:
                                                                            14,
                                                                        color: ColorWrapper
                                                                            .onLayerTertiary),
                                                                  ),
                                                                ),
                                                                const Gap(4),
                                                                Flexible(
                                                                  child: Text(
                                                                    ticket.comment ??
                                                                        "",
                                                                    maxLines: 5,
                                                                    style: TextStyleWrapper.textStyle600(
                                                                        fontSize:
                                                                            14,
                                                                        color: ColorWrapper
                                                                            .onLayerPrimary),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(8),
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Text(
                                                                    "Done ",
                                                                    style: TextStyleWrapper.textStyle400(
                                                                        color: ColorWrapper
                                                                            .chartBlue,
                                                                        fontSize:
                                                                            14),
                                                                  ),
                                                                  const Gap(2),
                                                                  Text(
                                                                    "by ",
                                                                    style: TextStyleWrapper.textStyle400(
                                                                        color: ColorWrapper
                                                                            .onLayerTertiary,
                                                                        fontSize:
                                                                            14),
                                                                  ),
                                                                  const Gap(2),
                                                                  Text(
                                                                    ticket.username ??
                                                                        "",
                                                                    style: TextStyleWrapper.textStyle400(
                                                                        color: ColorWrapper
                                                                            .onLayerPrimary,
                                                                        fontSize:
                                                                            14),
                                                                  ),
                                                                ],
                                                              ),
                                                              const Gap(16),
                                                              Text(
                                                                ticket.etaTime,
                                                                style: TextStyleWrapper
                                                                    .textStyle400(
                                                                        color: ColorWrapper
                                                                            .onLayerTertiary,
                                                                        fontSize:
                                                                            12),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                }).toList(),
                                              )
                                            ],
                                          );
                                        }).toList(),
                                      ),
                                      Container(
                                          child: state.ticketRemarkHistoryEntity !=
                                                      null &&
                                                  (state
                                                                  .ticketRemarkHistoryEntity!
                                                                  .ticketRemarkHistoryResponseModel
                                                                  .totalCount /
                                                              10)
                                                          .round() >=
                                                      state.pageNumber
                                              ? Container(
                                                  width: 100.w,
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 16, bottom: 16),
                                                  alignment: Alignment.center,
                                                  child: state.isLazyLoading
                                                      ? const SmallCircularLoader()
                                                      : InkWell(
                                                          onTap: loadMore,
                                                          child: Text(
                                                            "View more",
                                                            style: TextStyleWrapper
                                                                .textStyle600(
                                                                    fontSize:
                                                                        16,
                                                                    color: ColorWrapper
                                                                        .primaryColor),
                                                          ),
                                                        ),
                                                )
                                              : const Gap(0))
                                    ],
                                  ),
                                ),
                        );
                      }
                      return const NoDataFoundWidget();
                    },
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
