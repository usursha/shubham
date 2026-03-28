import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/ticket_details_breakdown_screen.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_bloc.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_event.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/bloc/ticket_details_tab_state.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/widgets/recent_ticket_grid_widget.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/widgets/recent_ticket_list_widget.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/widgets/tab_tile_widget.dart';
import 'package:ops360/app/feature/ticket_details_tab/presentation/widgets/ticket_history_list_widget.dart';

import '../../../../../Utils/utils.dart';
import '../widgets/ticket_history_grid_widget.dart';

class TicketDetailsTabWidget extends StatelessWidget {
  TicketDetailsTabWidget({super.key, required this.lastUpdatedDate, required this.userId, required this.ceName});

  final String lastUpdatedDate;
  final String userId;
  final String ceName;
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TicketDetailsTabBloc(ticketDetailsTabUseCase: serviceLocator())
        ..add(LoadRecentTicketsEvent())
        ..add(UpdateCEName())
        ..add(LoadTicketHistory()),
      child: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Recent Tickets",
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 17,
                    letterSpacing: -0.4,
                    color: const Color(0XFF2D2D2D),
                  ),
                ),
              ),
              BlocBuilder<TicketDetailsTabBloc, TicketDetailsTabState>(builder: (context, state) {
                return Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.read<TicketDetailsTabBloc>().add(ListGridToggleEvent(isGrid: false));
                      },
                      child: Container(
                        height: 32.px,
                        width: 48.px,
                        color: !state.isGrid ? AppColor.redColor : AppColor.whiteColor,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          child: SvgPicture.asset(
                            "assets/images/list_view.svg",
                            color: !state.isGrid ? Colors.white : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.read<TicketDetailsTabBloc>().add(ListGridToggleEvent(isGrid: true));
                      },
                      child: Container(
                        height: 32,
                        width: 48,
                        color: state.isGrid ? AppColor.redColor : AppColor.whiteColor,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.px, vertical: 4.px),
                          child: SvgPicture.asset(
                            "assets/images/grid_view.svg",
                            color: state.isGrid ? Colors.white : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              })
            ],
          ),
          BlocConsumer<TicketDetailsTabBloc, TicketDetailsTabState>(listener: (context, state) {
            if (state.flaggedStatus.isSuccess) {
              context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
            }
          }, builder: (context, state) {
            if (state.recentStatus.isLoading) {
              return SizedBox(
                width: 80.w,
                height: 200,
                child: const Center(child: SmallCircularLoader()),
              );
            }

            if (state.recentStatus.isError) {
              return Text(state.errorMsg);
            }

            if (state.recentStatus.isSuccess && state.updateCeNameStatus.isSuccess) {
              //print("ce-name data ${state.ceName}");
              return Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                          height: 64,
                          width: MediaQuery.of(context).size.width,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: false,
                            itemCount: state.recentTicketEntity!.recentTicketsResponseModel.data.length,
                            itemBuilder: (BuildContext ctx, int index) => GestureDetector(
                              onTap: () {
                                context.read<TicketDetailsTabBloc>().add(RecentTicketTabEvent(
                                    tabName: state.recentTicketEntity!.recentTicketsResponseModel.data[index].name));
                              },
                              child: TabTileWidget(
                                  headerText:
                                      state.recentTicketEntity!.recentTicketsResponseModel.data[index].count.toString(),
                                  footerText: state.recentTicketEntity!.recentTicketsResponseModel.data[index].name
                                      .toUpperCase(),
                                  isSelected: state.recentTicketTab ==
                                      state.recentTicketEntity!.recentTicketsResponseModel.data[index].name),
                            ),
                          )),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Text(
                      "Flagged Tickets",
                      style: TextStyleWrapper.textStyle600(
                        fontSize: 17,
                        letterSpacing: -0.4,
                        color: const Color(0XFF2D2D2D),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  state.flaggedTickets.isEmpty
                      ? const NoDataFoundWidget()
                      : SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: state.flaggedTickets.map((item) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.date,
                                        style:
                                            TextStyleWrapper.textStyle600(fontSize: 15, color: const Color(0xFF4D4D4D)),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      state.isGrid
                                          ? SizedBox(
                                              width: MediaQuery.of(context).size.width,
                                              child: item.data.isEmpty
                                                  ? const NoDataFoundWidget()
                                                  : Wrap(
                                                      children: item.data.map((ticket) {
                                                        return gridTile(
                                                            flaggedStatus: 0,
                                                            ticket: ticket,
                                                            context: context,
                                                            isFlagLoader:
                                                                state.ticketNoFlaggedStatus == ticket.ticketNumber,
                                                            valueData: state.ceName ?? "");
                                                      }).toList(),
                                                    ),
                                            )
                                          : Column(
                                              children: item.data.map((e) {
                                                return RecentTicketListWidget(
                                                  e: e,
                                                  valueData: state.ceName ?? "",
                                                  ctx: context,
                                                  userId: userId,
                                                  lastUpdatedDate: lastUpdatedDate,
                                                  ceName: ceName,
                                                );
                                              }).toList(),
                                            ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                  const SizedBox(
                    height: 16,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Text(
                      "Open Tickets",
                      style: TextStyleWrapper.textStyle600(
                        fontSize: 17,
                        letterSpacing: -0.4,
                        color: const Color(0XFF2D2D2D),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  state.openTickets.isEmpty
                      ? const NoDataFoundWidget()
                      : SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: state.openTickets.map((item) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.date,
                                        style:
                                            TextStyleWrapper.textStyle600(fontSize: 15, color: const Color(0xFF4D4D4D)),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      state.isGrid
                                          ? SizedBox(
                                              width: MediaQuery.of(context).size.width,
                                              child: item.data.isEmpty
                                                  ? const NoDataFoundWidget()
                                                  : Wrap(
                                                      children: item.data.map((ticket) {
                                                        return Padding(
                                                          padding: const EdgeInsets.only(bottom: 10, right: 10),
                                                          child: InkWell(
                                                            onTap: () {
                                                              context.router
                                                                  .push(TicketDetailsBreakdownRoute(
                                                                isFromTicketDetails: true,
                                                                ticketNo: ticket.ticketNumber,
                                                                atmId: ticket.atmId,
                                                                valueData: state.ceName,
                                                                flagStatus: ticket.flagStatus,
                                                                userId: userId,
                                                                lastUpdatedDate: lastUpdatedDate,
                                                                ceName: ceName,
                                                              ))
                                                                  .then((value) {
                                                                context
                                                                    .read<TicketDetailsTabBloc>()
                                                                    .add(LoadRecentTicketsEvent());
                                                              });

                                                              // Navigator.push(
                                                              //         context,
                                                              //         MaterialPageRoute(
                                                              //             builder: (context) =>
                                                              //                 TicketDetailsBreakdownScreen(
                                                              //                     isFromTicketDetails: true,
                                                              //                     ticketNo: ticket.ticketNumber,
                                                              //                     atmId: ticket.atmId,
                                                              //                     valueData: state.ceName,
                                                              //                     flagStatus: ticket.flagStatus)))
                                                              //     .then((value) {
                                                              //   context
                                                              //       .read<TicketDetailsTabBloc>()
                                                              //       .add(LoadRecentTicketsEvent());
                                                              // });
                                                            },
                                                            child: gridTile(
                                                                flaggedStatus: 1,
                                                                ticket: ticket,
                                                                context: context,
                                                                isFlagLoader:
                                                                    state.ticketNoFlaggedStatus == ticket.ticketNumber,
                                                                valueData: state.ceName ?? ""),
                                                          ),
                                                        );
                                                      }).toList(),
                                                    ),
                                            )
                                          : Column(
                                              children: item.data.map((e) {
                                                return RecentTicketListWidget(
                                                  e: e,
                                                  valueData: state.ceName ?? "",
                                                  ctx: context,
                                                  userId: userId,
                                                  lastUpdatedDate: lastUpdatedDate,
                                                  ceName: ceName,
                                                );
                                              }).toList(),
                                            ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                  statusWidget(),
                  const SizedBox(
                    height: 16,
                  ),
                ],
              );
            }
            return const SizedBox();
          }),
          const SizedBox(
            height: 21,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Ticket History",
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 17,
                    letterSpacing: -0.4,
                    color: const Color(0XFF2D2D2D),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 21,
          ),
          BlocBuilder<TicketDetailsTabBloc, TicketDetailsTabState>(builder: (context, state) {
            if (state.ticketHistoryStatus.isLoading) {
              return SizedBox(
                width: 80.w,
                height: 200,
                child: const Center(child: SmallCircularLoader()),
              );
            }

            if (state.ticketHistoryStatus.isError) {
              return Text(state.errorMsg);
            }

            if (state.ticketHistoryStatus.isSuccess) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                          height: 64,
                          width: MediaQuery.of(context).size.width,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: false,
                            itemCount:
                                state.ticketDetailsTabEntity!.nTicketHistoryResponseModel.data.data.tabData.length,
                            itemBuilder: (BuildContext ctx, int index) => GestureDetector(
                              onTap: () {
                                context.read<TicketDetailsTabBloc>().add(TicketHistoryTabEvent(
                                    tabName: state.ticketDetailsTabEntity!.nTicketHistoryResponseModel.data.data
                                        .tabData[index].tabName));
                              },
                              child: TabTileWidget(
                                  headerText: state.ticketDetailsTabEntity!.nTicketHistoryResponseModel.data.data
                                      .tabData[index].tabCount
                                      .toString(),
                                  footerText: state.ticketDetailsTabEntity!.nTicketHistoryResponseModel.data.data
                                      .tabData[index].tabName
                                      .toUpperCase(),
                                  isSelected: state.ticketHistoryTab ==
                                      state.ticketDetailsTabEntity!.nTicketHistoryResponseModel.data.data.tabData[index]
                                          .tabName),
                            ),
                          )),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          context.read<TicketDetailsTabBloc>().add(SortEnableEvent(isSortEnable: !state.isSortEnable));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: const BorderRadius.all(Radius.circular(8)),
                              border: Border.all(color: const Color(0xFFD9D9D9))),
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                "assets/images/sort.svg",
                                color: AppColor.redColor,
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Text(
                                "Sort By",
                                style: TextStyleWrapper.textStyle600(color: AppColor.blackColor, fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.all(Radius.circular(8)),
                            border: Border.all(color: const Color(0xFFD9D9D9))),
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                        width: 423,
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              "assets/images/search.svg",
                              color: AppColor.redColor,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Flexible(
                              child: TextField(
                                controller: searchController,
                                onChanged: (value) {
                                  context.read<TicketDetailsTabBloc>().add(TicketHistorySearch(searchTerm: value));
                                },
                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                decoration: InputDecoration(
                                  isDense: true,
                                  hintText: "Search by Ticket No, Owner and Sub Call Type ",
                                  hintStyle: TextStyleWrapper.textStyle500(
                                      letterSpacing: -0.4.px, fontSize: 14, color: ColorWrapper.onLayerPrimary),
                                  border: InputBorder.none, // Your hint text
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Visibility(
                      visible: state.isSortEnable,
                      child: Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                            width: 250.px,
                            decoration: const BoxDecoration(
                              color: AppColor.whiteColor,
                              border: Border(
                                  top: BorderSide(
                                      strokeAlign: BorderSide.strokeAlignInside, color: AppColor.redColor, width: 0.8),
                                  bottom: BorderSide(
                                      strokeAlign: BorderSide.strokeAlignInside, color: AppColor.redColor, width: 0.8)),
                            ),
                            child: Row(children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: sortByTile(
                                    context: context,
                                    title: "Newest",
                                    isSortAsc: true,
                                    isSelected: state.isSortAsc,
                                    data: state.sortTicketData),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                child: sortByTile(
                                    context: context,
                                    title: "Oldest",
                                    isSortAsc: false,
                                    isSelected: !state.isSortAsc,
                                    data: state.sortTicketData),
                              ),
                            ]),
                          ),
                          Positioned(
                            top: 0,
                            left: 0,
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Container(height: 6, width: 100, color: Colors.white),
                            ),
                          ),
                        ],
                      )),
                  const SizedBox(
                    height: 16,
                  ),
                  state.sortTicketData.isEmpty
                      ? const NoDataFoundWidget()
                      : SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Container(
                              margin: const EdgeInsets.only(top: 10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: state.sortTicketData.map((item) {
                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.date,
                                        style:
                                            TextStyleWrapper.textStyle600(fontSize: 15, color: const Color(0xFF4D4D4D)),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      state.isGrid
                                          ? SizedBox(
                                              width: MediaQuery.of(context).size.width,
                                              child: item.data.isEmpty
                                                  ? const NoDataFoundWidget()
                                                  : Wrap(
                                                      children: item.data.map((e) {
                                                        return gridTile2(
                                                            ticket: e, context: context, valueData: state.ceName ?? "");
                                                      }).toList(),
                                                    ),
                                            )
                                          : SingleChildScrollView(
                                              // scrollDirection: Axis.horizontal,
                                              child: Column(
                                                children: item.data.map((e) {
                                                  return Padding(
                                                    padding: const EdgeInsets.only(bottom: 2),
                                                    child: TicketHistoryListWidget(
                                                      ticketItem: e,
                                                      ctx: context,
                                                      ceName: ceName,
                                                      lastUpdatedDate: lastUpdatedDate,
                                                      userId: userId,
                                                    ),
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        )
                ],
              );
            }
            return const SizedBox();
          }),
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

  Widget sortByTile(
      {required List<TicketHistoryData> data,
      required BuildContext context,
      required String title,
      required bool isSortAsc,
      required bool isSelected}) {
    return InkWell(
      onTap: () => context.read<TicketDetailsTabBloc>().add(SortAscEvent(isSortAsc: isSortAsc, data: data)),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
            color: isSelected ? AppColor.redColor : AppColor.whiteColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey, width: 0.5)),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: AppSize.fw400,
            color: isSelected ? AppColor.whiteColor : const Color(0XFF2D2D2D),
          ),
        ),
      ),
    );
  }

  Widget gridTile(
      {required int flaggedStatus,
      required FlagedTicketData ticket,
      required BuildContext context,
      required bool isFlagLoader,
      required String valueData}) {
    return Container(
      width: 412,
      margin: const EdgeInsets.only(bottom: 10, right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border(
          top: BorderSide(color: Color(int.parse("${ticket.color.border}")), width: 4), // Top border color
        ),
        color: Color(int.parse("${ticket.color.fill}")).withOpacity(0.9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 250,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ticket No: ",
                            style: GoogleFonts.lato(
                                fontSize: 15.px,
                                fontWeight: AppSize.fw400,
                                color: AppColor.greyLightColor,
                                letterSpacing: -0.4.px),
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onTap: () {
                                  context.router
                                      .push(TicketDetailsBreakdownRoute(
                                    isFromTicketDetails: true,
                                    ticketNo: ticket.ticketNumber,
                                    atmId: ticket.atmId,
                                    valueData: valueData,
                                    flagStatus: ticket.flagStatus,
                                    userId: userId,
                                    lastUpdatedDate: lastUpdatedDate,
                                    ceName: ceName,
                                  ))
                                      .then((value) {
                                    context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                                  });

                                  // Navigator.push(
                                  //     context,
                                  //     MaterialPageRoute(
                                  //         builder: (context) => TicketDetailsBreakdownScreen(
                                  //             isFromTicketDetails: true,
                                  //             ticketNo: ticket.ticketNumber,
                                  //             atmId: ticket.atmId,
                                  //             valueData: valueData,
                                  //             flagStatus: ticket.flagStatus))).then((value) {
                                  //   context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                                  // });
                                },
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.ticketNumber));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(
                                    ticket.ticketNumber == null || ticket.ticketNumber.isEmpty
                                        ? "N/A"
                                        : ticket.ticketNumber,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px,
                                        fontWeight: AppSize.fw600,
                                        letterSpacing: -0.4.px,
                                        color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                    isFlagLoader
                        ? const SmallCircularLoader()
                        : GestureDetector(
                            onTap: () {
                              context
                                  .read<TicketDetailsTabBloc>()
                                  .add(UpdateFlagEvent(isFlagged: flaggedStatus, ticketNo: ticket.ticketNumber));
                            },
                            child: ticket.flagStatus == 1
                                ? SvgPicture.asset('assets/images/flag_red.svg')
                                : SvgPicture.asset('assets/images/flag_grey.svg'),
                          ), //Flag List
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Owner",
                            style: GoogleFonts.lato(
                                fontSize: 15.px,
                                fontWeight: AppSize.fw400,
                                color: AppColor.greyLightColor,
                                letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.owner));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.owner == null || ticket.owner.isEmpty ? "N/A" : ticket.owner,
                                    // maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px,
                                        fontWeight: AppSize.fw600,
                                        letterSpacing: -0.4.px,
                                        color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    SizedBox(
                      width: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Sub Call Type",
                            style: GoogleFonts.lato(
                                fontSize: 15.px,
                                fontWeight: AppSize.fw400,
                                color: AppColor.greyLightColor,
                                letterSpacing: -0.4.px),
                          ),
                          SizedBox(
                            height: 4.px,
                          ),
                          Tooltip(
                              message: "double tap to copy",
                              textAlign: TextAlign.right,
                              preferBelow: false,
                              excludeFromSemantics: false,
                              verticalOffset: 10,
                              child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.subcall));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Text(ticket.subcall == null || ticket.subcall.isEmpty ? "N/A" : ticket.subcall,
                                    // maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.lato(
                                        fontSize: 15.px,
                                        fontWeight: AppSize.fw600,
                                        letterSpacing: -0.4.px,
                                        color: Color(0XFF2D2D2D))),
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                SizedBox(
                  width: 360,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Latest Resolution ETA",
                        style: GoogleFonts.lato(
                            fontSize: 15.px,
                            fontWeight: AppSize.fw400,
                            color: AppColor.greyLightColor,
                            letterSpacing: -0.4.px),
                      ),
                      SizedBox(
                        height: 4.px,
                      ),
                      Tooltip(
                          message: "double tap to copy",
                          textAlign: TextAlign.right,
                          preferBelow: false,
                          excludeFromSemantics: false,
                          verticalOffset: 10,
                          child: InkWell(
                            onDoubleTap: () {
                              Clipboard.setData(ClipboardData(text: formatDate(ticket.etaDateTime)));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Copied to clipboard')),
                              );
                            },
                            child: Text(formatDate(ticket.etaDateTime),
                                // maxLines: 1,
                                // overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.lato(
                                    fontSize: 15.px,
                                    fontWeight: AppSize.fw600,
                                    letterSpacing: -0.4.px,
                                    color: Color(0XFF2D2D2D))),
                          )),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8.px), // Round bottom-left corner
                bottomRight: Radius.circular(8.px), // Round bottom-right corner
              ),
              color: AppColor.whiteColor,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Error ",
                      style: GoogleFonts.lato(
                          fontSize: 15.px,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyLightColor,
                          letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Tooltip(
                        message: "double tap to copy",
                        textAlign: TextAlign.right,
                        preferBelow: false,
                        excludeFromSemantics: false,
                        verticalOffset: 10,
                        child: InkWell(
                          onDoubleTap: () {
                            Clipboard.setData(ClipboardData(text: ticket.error));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Copied to clipboard')),
                            );
                          },
                          child: Text(ticket.error == null || ticket.error.isEmpty ? "N/A" : ticket.error,
                              // maxLines: 1,
                              // overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lato(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  letterSpacing: -0.4.px,
                                  color: Color(0XFF2D2D2D))),
                        )),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "ETA for Travel ",
                          style: GoogleFonts.lato(
                              fontSize: 15.px,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                              letterSpacing: -0.4.px),
                        ),
                        SizedBox(
                          height: 4.px,
                        ),
                        Tooltip(
                            message: "double tap to copy",
                            textAlign: TextAlign.right,
                            preferBelow: false,
                            excludeFromSemantics: false,
                            verticalOffset: 10,
                            child: InkWell(
                                onDoubleTap: () {
                                  Clipboard.setData(ClipboardData(text: ticket.travelEta.toString()));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Copied to clipboard')),
                                  );
                                },
                                child: Utils.naWidget()

                                // Utils.etaForTravel(travelEta: ticket.travelEta == null ? ""  : ticket.travelEta.toString(), travelTime: ticket.travelTime ?? "")

                                // Text(ticket.travelEta == null || ticket.travelEta.toString().isEmpty ? "N/A" : ticket.travelEta.toString(),
                                //     // maxLines: 1,
                                //     // overflow: TextOverflow.ellipsis,
                                //     style: GoogleFonts.lato(fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: Color(0XFF2D2D2D))
                                // ),
                                )),
                      ],
                    ),
                    InkWell(
                      onTap: () async {
                        context.router
                            .push(TicketDetailsBreakdownRoute(
                          isFromTicketDetails: true,
                          ticketNo: ticket.ticketNumber,
                          atmId: ticket.atmId,
                          valueData: valueData,
                          flagStatus: ticket.flagStatus,
                          userId: userId,
                          lastUpdatedDate: lastUpdatedDate,
                          ceName: ceName,
                        ))
                            .then((value) {
                          context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                        });

                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => TicketDetailsBreakdownScreen(
                        //             isFromTicketDetails: true,
                        //             ticketNo: ticket.ticketNumber,
                        //             atmId: ticket.atmId,
                        //             valueData: valueData,
                        //             flagStatus: ticket.flagStatus))).then((value) {
                        //   context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                        // });
                      },
                      child: Container(
                        height: 24.px,
                        width: 24.px,
                        padding: EdgeInsets.all(4.px),
                        decoration: const BoxDecoration(
                          color: AppColor.greyColor, // Background color of the circle
                          shape: BoxShape.circle, // Makes the container circular
                        ),
                        child: SvgPicture.asset("assets/images/arrow.svg"),
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget gridTile2({required TicketItem ticket, required BuildContext context, required String valueData}) {
    return Container(
      width: 412,
      margin: const EdgeInsets.only(bottom: 10, right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: const Border(
          top: BorderSide(color: ColorWrapper.greyColor, width: 4), // Top border color
        ),
        color: ColorWrapper.whiteColor,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Ticket No: ",
                style: GoogleFonts.lato(
                    fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.greyLightColor, letterSpacing: -0.4.px),
              ),
              Tooltip(
                  message: "double tap to copy",
                  textAlign: TextAlign.right,
                  preferBelow: false,
                  excludeFromSemantics: false,
                  verticalOffset: 10,
                  child: InkWell(
                    onTap: () {
                      context.router
                          .push(TicketDetailsBreakdownRoute(
                        isFromTicketDetails: true,
                        enableFlagIcon: false,
                        ticketNo: ticket.ticketNumber,
                        atmId: ticket.atmId,
                        valueData: valueData,
                        flagStatus: ticket.flagStatus,
                        userId: userId,
                        lastUpdatedDate: lastUpdatedDate,
                        ceName: ceName,
                      ))
                          .then((value) {
                        context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                      });

                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (context) => TicketDetailsBreakdownScreen(
                      //             isFromTicketDetails: false,
                      //             ticketNo: ticket.ticketNumber,
                      //             atmId: ticket.atmId,
                      //             enableFlagIcon: false,
                      //             valueData: valueData,
                      //             flagStatus: ticket.flagStatus))).then((value) {
                      //   context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                      // });
                    },
                    onDoubleTap: () {
                      Clipboard.setData(ClipboardData(text: ticket.ticketNumber));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Copied to clipboard')),
                      );
                    },
                    child: Text(
                        ticket.ticketNumber == null || ticket.ticketNumber.isEmpty ? "N/A" : ticket.ticketNumber,
                        // maxLines: 1,
                        // overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.lato(
                            fontSize: 15.px,
                            fontWeight: AppSize.fw600,
                            letterSpacing: -0.4.px,
                            color: Color(0XFF2D2D2D))),
                  )),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 226,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "CE Name",
                      style: GoogleFonts.lato(
                          fontSize: 15.px,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyLightColor,
                          letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Tooltip(
                        message: "double tap to copy",
                        textAlign: TextAlign.right,
                        preferBelow: false,
                        excludeFromSemantics: false,
                        verticalOffset: 10,
                        child: InkWell(
                          onDoubleTap: () {
                            Clipboard.setData(ClipboardData(text: ticket.ceName));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Copied to clipboard')),
                            );
                          },
                          child: Text(ticket.ceName == null || ticket.ceName.isEmpty ? "N/A" : ticket.ceName,
                              // maxLines: 1,
                              // overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lato(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  letterSpacing: -0.4.px,
                                  color: Color(0XFF2D2D2D))),
                        )),
                  ],
                ),
              ),
              SvgPicture.asset("assets/images/flag_grey.svg")
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Owner",
                      style: GoogleFonts.lato(
                          fontSize: 15.px,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyLightColor,
                          letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Tooltip(
                        message: "double tap to copy",
                        textAlign: TextAlign.right,
                        preferBelow: false,
                        excludeFromSemantics: false,
                        verticalOffset: 10,
                        child: InkWell(
                          onDoubleTap: () {
                            Clipboard.setData(ClipboardData(text: ticket.owner));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Copied to clipboard')),
                            );
                          },
                          child: Text(ticket.owner,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lato(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  letterSpacing: -0.4.px,
                                  color: Color(0XFF2D2D2D))),
                        )),
                  ],
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sub Call Type",
                      style: GoogleFonts.lato(
                          fontSize: 15.px,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyLightColor,
                          letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Text(ticket.subcall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.lato(
                            fontSize: 15.px,
                            fontWeight: AppSize.fw600,
                            letterSpacing: -0.4.px,
                            color: Color(0XFF2D2D2D))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Vendor",
                      style: GoogleFonts.lato(
                          fontSize: 15.px,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyLightColor,
                          letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Text(ticket.vendor,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.lato(
                            fontSize: 15.px,
                            fontWeight: AppSize.fw600,
                            letterSpacing: -0.4.px,
                            color: Color(0XFF2D2D2D))),
                  ],
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Duration",
                      style: GoogleFonts.lato(
                          fontSize: 15.px,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyLightColor,
                          letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Text(ticket.downTime.isNotEmpty ? ticket.downTime : "NA",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.lato(
                            fontSize: 15.px,
                            fontWeight: AppSize.fw600,
                            letterSpacing: -0.4.px,
                            color: Color(0XFF2D2D2D))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8), // Round bottom-left corner
                bottomRight: Radius.circular(8), // Round bottom-right corner
              ),
              color: AppColor.whiteColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Error ",
                      style: GoogleFonts.lato(
                          fontSize: 15.px,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyLightColor,
                          letterSpacing: -0.4.px),
                    ),
                    SizedBox(
                      height: 4.px,
                    ),
                    Tooltip(
                        message: "double tap to copy",
                        textAlign: TextAlign.right,
                        preferBelow: false,
                        excludeFromSemantics: false,
                        verticalOffset: 10,
                        child: InkWell(
                          onDoubleTap: () {
                            Clipboard.setData(ClipboardData(text: ticket.error));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Copied to clipboard')),
                            );
                          },
                          child: Text(ticket.error == null || ticket.error.isEmpty ? "N/A" : ticket.error,
                              // maxLines: 1,
                              // overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.lato(
                                  fontSize: 15.px,
                                  fontWeight: AppSize.fw600,
                                  letterSpacing: -0.4.px,
                                  color: Color(0XFF2D2D2D))),
                        )),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Resolution ",
                          style: GoogleFonts.lato(
                              fontSize: 15.px,
                              fontWeight: AppSize.fw400,
                              color: AppColor.greyLightColor,
                              letterSpacing: -0.4.px),
                        ),
                        SizedBox(
                          height: 4.px,
                        ),
                        Tooltip(
                            message: "double tap to copy",
                            textAlign: TextAlign.right,
                            preferBelow: false,
                            excludeFromSemantics: false,
                            verticalOffset: 10,
                            child: InkWell(
                              onDoubleTap: () {
                                Clipboard.setData(ClipboardData(text: ""));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Copied to clipboard')),
                                );
                              },
                              child: Text("",
                                  //ticket.travelEta == null || ticket.travelEta.toString().isEmpty ? "N/A" : ticket.travelEta.toString(),
                                  // maxLines: 1,
                                  // overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.lato(
                                      fontSize: 15.px,
                                      fontWeight: AppSize.fw600,
                                      letterSpacing: -0.4.px,
                                      color: Color(0XFF2D2D2D))),
                            )),
                      ],
                    ),
                    InkWell(
                      onTap: () async {
                        context.router
                            .push(TicketDetailsBreakdownRoute(
                          isFromTicketDetails: true,
                          enableFlagIcon: false,
                          ticketNo: ticket.ticketNumber,
                          atmId: ticket.atmId,
                          valueData: valueData,
                          flagStatus: ticket.flagStatus,
                          userId: userId,
                          lastUpdatedDate: lastUpdatedDate,
                          ceName: ceName,
                        ))
                            .then((value) {
                          context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                        });

                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => TicketDetailsBreakdownScreen(
                        //             isFromTicketDetails: false,
                        //             ticketNo: ticket.ticketNumber,
                        //             atmId: ticket.atmId,
                        //             enableFlagIcon: false,
                        //             valueData: valueData,
                        //             flagStatus: ticket.flagStatus))).then((value) {
                        //   context.read<TicketDetailsTabBloc>().add(LoadRecentTicketsEvent());
                        // });
                      },
                      child: Container(
                        height: 24.px,
                        width: 24.px,
                        padding: EdgeInsets.all(4.px),
                        decoration: const BoxDecoration(
                          color: AppColor.greyColor, // Background color of the circle
                          shape: BoxShape.circle, // Makes the container circular
                        ),
                        child: SvgPicture.asset("assets/images/arrow.svg"),
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  String formatDate(String? apiDate) {
    if (apiDate == null || apiDate.isEmpty) {
      return "N/A"; // Return a default value for null or empty dates
    }
    try {
      DateTime parsedDate = DateTime.parse(apiDate);
      DateFormat outputFormat = DateFormat("dd MMM ‘yy, h:mm a");
      return outputFormat.format(parsedDate);
    } catch (e) {
      return "N/A";
    }
  }

  Widget statusWidget() {
    return Row(
      children: [
        Text(
          "Status: ",
          style: GoogleFonts.lato(
              fontSize: 15.px, fontWeight: AppSize.fw600, letterSpacing: -0.4.px, color: const Color(0XFF2D2D2D)),
        ),
        SizedBox(
          width: 5.px,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            statusTile(statusColor: const Color(0XFF23A36D), title: "Travelling"),
            SizedBox(
              width: 5.px,
            ),
            statusTile(statusColor: const Color(0XFF00A7DB), title: "Updated Tickets"),
            SizedBox(
              width: 5.px,
            ),
            statusTile(statusColor: const Color(0XFFE23A3A), title: "Timed Out"),
          ],
        ),
      ],
    );
  }

  Widget statusTile({required Color statusColor, required String title}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          Icons.circle,
          size: 12,
          color: statusColor,
        ),
        SizedBox(
          width: 5.px,
        ),
        Text(
          title,
          style: GoogleFonts.lato(
              fontSize: 15.px, fontWeight: AppSize.fw400, letterSpacing: -0.4.px, color: const Color(0XFF737373)),
        )
      ],
    );
  }
}
