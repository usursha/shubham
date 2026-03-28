import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/web_charts/machines_chart/machines_chart.dart';
import 'package:flutter_framework/app/feature/web_charts/mtd_uptime_chart/mtd_uptime_chart.dart';
import 'package:flutter_framework/app/feature/web_charts/ticket_raised_chart/ticket_raised_graph.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/dashbboard/presentation/bloc/dashboard_bloc.dart';
import 'package:ops360/app/feature/dashbboard/presentation/bloc/dashboard_event.dart';
import 'package:ops360/app/feature/dashbboard/presentation/bloc/dashboard_state.dart';
import 'package:universal_html/js.dart';

import '../../../../../Common_Widgets/bar_chart_main_page.dart';
import '../../../../../Common_Widgets/barchart_garph.dart';
import '../../../../../Data/Local/shared_preference.dart';
import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/constants.dart';
import '../../../../../Utils/Constants/size.dart';
import '../../../../../View/CM/View/Screens/CE_Details/ce_details_screen.dart';
import '../../../../../View/CM/View/Screens/flagged_ticket/flagged_ticket_screen.dart';

class DashboardPage extends StatelessWidget {
  final ScrollController _tableScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  DashboardPage({super.key});

  @override
  Widget build(BuildContext buildContext) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tableScrollController.addListener(() {
        buildContext.read<DashBoardBloc>().add(ScrollChangeEvent(offset: _tableScrollController.offset));
      });
    });

    final dashBoardBloc = DashBoardBloc(
        machinesDataUc: serviceLocator(),
        mtdUptimeUseCase: serviceLocator(),
        ticketRaisedDataUseCase: serviceLocator(),
        cmSynopsisUseCase: serviceLocator(),
        getDashboardTargetMTDChartUC: serviceLocator());

    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => dashBoardBloc
              ..add(MachinesDataEvent())
              ..add(MtdUptimeEvent())
              ..add(TicketRaisedEvent())
              ..add(GetDashboardTargetMTDChartEvent())
              ..add(CmSynopsisDataEvent())
              ..add(CeNameEvent())),
      ],
      child: Container(
        padding: const EdgeInsets.only(right: 16, top: 16, left: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<DashBoardBloc, DashboardState>(builder: (context, state) {
              if (state.ceNameStatus!.isLoading) {
                return const Center(
                  child: SmallCircularLoader(),
                );
              }
              if (state.ceNameStatus!.isError) {
                return const Center(
                  child: Text("No data found"),
                );
              }
              if (state.ceNameStatus!.isSuccess) {
                return Row(
                  children: [
                    Expanded(child: titleWidget(cesFirstName: state.ceName)),
                  ],
                );
              }
              return Container();
            }),
            const Gap(10),
            Row(
              children: [
                BlocBuilder<DashBoardBloc, DashboardState>(builder: (context, state) {
                  return MtdUptimeGraphWidget(
                    showSlider: true,
                    isLoading: state.mtdUptimeStatus!.isLoading || state.mtdUptimeStatus!.isInitial,
                    lastUpdated: state.lastUpdatedAt ?? "",
                    dropdownItems: state.mtdUptimeEntity?.mtdUptimeResponse.map((e) => e.bankName ?? "").toList() ?? [],
                    selectedValue: state.selectedMtdUptimeValue,
                    mtdUptimeResponse: state.mtdUptimeEntity?.mtdUptimeResponse
                        .map((e) => MtdModel(bankName: e.bankName, mtdData: e.mtdUptime, lastUpdatedAt: e.dateTime))
                        .toList(),
                    sliderValue: state.sliderValue ?? 0,
                    onDropdownChanged: (String? value) {
                      context.read<DashBoardBloc>().add(MtdItemChangeEvent(selectedItem: value));
                    },
                  );
                }),
                const Gap(12),
                BlocBuilder<DashBoardBloc, DashboardState>(builder: (context, state) {
                  return MachinesChartWidget(
                    isLoading: state.machinesStatus!.isLoading || state.machinesStatus!.isInitial,
                    title: 'Machines',
                    assignedCount: state.machinesEntity?.machinesResponse.totalAtm ?? 0,
                    operationalCount: state.machinesEntity?.machinesResponse.upAtm ?? 0,
                    downCount: state.machinesEntity?.machinesResponse.downAtm ?? 0,
                  );
                }),
                const Gap(12),
                BlocBuilder<DashBoardBloc, DashboardState>(builder: (context, state) {
                  return TicketRaisedGraph(
                      isLoading: state.ticketRaisedStatus!.isLoading || state.ticketRaisedStatus!.isInitial,
                      ticketList: (state.ticketRaisedEntity?.ticketDataResponse.data ?? [])
                          .map((e) => TicketDataModel(ticketColor: e.color, ticketType: e.title, ticketData: e.value))
                          .toList());
                }),
              ],
            ),
            const Gap(20),
            InkWell(
              onTap: () {
                // Navigator.of(buildContext).push(
                //   MaterialPageRoute(builder: (context) => BarChartMainPage1(monthSummary: null,)),
                // );
              },
              child: Text('CM Synopsis',
                  textAlign: TextAlign.center, style: TextStyleWrapper.textStyle600(fontSize: 20.px, color: ColorWrapper.onLayerPrimary)),
            ),
            const Gap(10),
            Text("Detailed summary of today's tasks for the assigned Channel Executives.",
                style: TextStyleWrapper.textStyle400(fontSize: 15.px, letterSpacing: -0.4.px, color: ColorWrapper.greyColorLight)),
            Expanded(
              child: BlocBuilder<DashBoardBloc, DashboardState>(builder: (context, state) {
                return getListOfCmSynopsis(context: context, state: state);
              }),
            ),
            Gap(16),
            getBottomWidget()
          ],
        ),
      ),
    );
  }

  Widget getListOfCmSynopsis({required BuildContext context, required DashboardState state}) {
    if (state.cmSynopsisStatus!.isLoading) {
      return const Center(
        child: SizedBox(
          height: 35,
          width: 35,
          child: SmallCircularLoader(),
        ),
      );
    }

    if (state.cmSynopsisStatus!.isError) {
      return const Center(
        child: Text("No Data Found..."),
      );
    }

    if (state.cmSynopsisStatus!.isSuccess) {
      return Container(
        width: MediaQuery.of(context).size.width * 0.93,
        height: MediaQuery.of(context).size.height * 0.40,
        decoration: const BoxDecoration(
          color: Color(0XFFD9D9D9),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        child: RawScrollbar(
          thumbVisibility: true,
          controller: _tableScrollController,
          thumbColor: ColorWrapper.onLayerPrimary,
          trackRadius: const Radius.circular(12),
          trackVisibility: true,
          thickness: 4,
          trackColor: ColorWrapper.searchBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          // mainAxisMargin: 60,
          // crossAxisMargin: 4.0,
          padding: EdgeInsets.only(top: (state.isTop ?? false) ? 56.0 : 0.0, right: 2.0),
          child: SingleChildScrollView(
            controller: _tableScrollController,
            child: DataTable(
                dataTextStyle: GoogleFonts.lato(
                  textStyle: TextStyle(fontSize: 15.px, fontWeight: AppSize.fw400, color: AppColor.blackColor, letterSpacing: -0.4),
                ),
                columnSpacing: 5.px,
                columns: [
                  buildColumn(title: "Travel\nStatus"),
                  buildColumn(title: "Down Ticket\nETA Expired", width: 114.px),
                  buildColumn(title: "Uptime\nStatus", width: 90.px),
                  buildColumn(
                    title: "Need\nFollow Up",
                    width: 90.px,
                    // onTap: () {
                    //   Navigator.of(context).push(
                    //     MaterialPageRoute(builder: (context) =>  BarChartPage()),
                    //   );
                    // },
                  ),
                  buildColumn(title: "Name of\nChannel Executive", width: 210.px),
                  buildColumn(title: "MTD\nUptime", width: 100.px),
                  buildColumn(title: "Sampatti\nTxn Vs Target", width: 150.px),
                  buildColumn(title: "Down\nMachines", height: 100.px),
                  buildColumn(title: "Site Visit\nCompletion", width: 100.px),
                  buildColumn(title: "Distance\nCovered", width: 100.px),
                  buildColumn(title: "", width: 20.px),
                ],
                rows: state.cmSynopsisEntity!.cmSynopsisRes.map((item) {
                  var index = state.cmSynopsisEntity!.cmSynopsisRes.indexOf(item);

                  return DataRow(
                      color: index % 2 == 0 ? WidgetStateProperty.all(AppColor.whiteColor) : WidgetStateProperty.all(ColorWrapper.tableRowEven),
                      cells: [
                        DataCell(Container(
                          width: 74.px,
                          alignment: Alignment.centerLeft,
                          child: SvgPicture.asset(travelStatus(
                            travelStatus: item.currentStatus ?? "",
                          )),
                        )),
                        DataCell(SizedBox(
                          width: 114.px,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  item.ticketEx == 0
                                      ? SvgPicture.asset('assets/images/time_out_disable.svg')
                                      : SvgPicture.asset('assets/images/time_out_enable.svg'),
                                  if (item.ticketEx != null &&
                                      int.tryParse(item.ticketEx.toString()) != null &&
                                      int.parse(item.ticketEx.toString()) >= 1)
                                    Positioned(
                                      right: getHeaderSpace(item.ticketEx.toString())[0],
                                      top: getHeaderSpace(item.ticketEx.toString())[1],
                                      child: Container(
                                        decoration: BoxDecoration(color: const Color(0xFFFF9800), borderRadius: BorderRadius.circular(2.0)
                                            // shape: BoxShape.rectangle,
                                            ),
                                        child: Center(
                                            child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                                          child: Text(
                                            '${item.ticketEx ?? 0}',
                                            style: GoogleFonts.lato(
                                                color: AppColor.whiteColor, letterSpacing: -0.4, fontWeight: AppSize.fw600, fontSize: 10.px),
                                          ),
                                        )),
                                      ),
                                    )
                                ],
                              ),
                            ],
                          ),
                        )),
                        DataCell(getSubHeaderColor(Container(
                          width: 90.px,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () {
                                  onCeClicked(index, state: state, context: context);
                                },
                                child: uptimeStatusWidget(item.totalUptime ?? "0"),
                              ),
                            ],
                          ),
                        ))),
                        DataCell(
                          SizedBox(
                            width: 90.px,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    item.flagStatus == 1
                                        ? SvgPicture.asset('assets/images/flag_red.svg')
                                        : SvgPicture.asset('assets/images/flag_grey.svg'),
                                    if (item.flagStatus == 1 &&
                                        item.countFlagStatus != null &&
                                        item.countFlagStatus is int &&
                                        (item.countFlagStatus ?? 0) > 0)
                                      Positioned(
                                        right: getHeaderSpace(item.countFlagStatus.toString())[0],
                                        top: getHeaderSpace(item.countFlagStatus.toString())[1],
                                        child: Container(
                                          decoration: BoxDecoration(color: const Color(0xFFFF9800), borderRadius: BorderRadius.circular(2.0)
                                              // color: Color(0xFFFFBF34),
                                              // shape: BoxShape.circle,
                                              ),
                                          constraints: const BoxConstraints(
                                            minWidth: 10,
                                            minHeight: 10,
                                          ),
                                          child: Center(
                                              child: Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 4),
                                            child: Text(
                                              '${item.countFlagStatus ?? 0}',
                                              style: GoogleFonts.lato(
                                                  color: AppColor.whiteColor, letterSpacing: -0.4, fontWeight: AppSize.fw600, fontSize: 10.px),
                                            ),
                                          )),
                                        ),
                                      )
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        DataCell(SizedBox(
                          width: 210.px,
                          child: getSubHeaderText(item.channelExecutiveName ?? "", index, context: context, state: state),
                        )),
                        DataCell(SizedBox(
                          width: 100.px,
                          child: getSubHeaderText(
                              state: state, context: context, item.totalUptime ?? "NA", index, color: getColor(dataValue: item.totalUptime ?? "")),
                        )),
                        DataCell(SizedBox(
                          width: 160.px,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ConstrainedBox(
                                constraints: const BoxConstraints(minWidth: 61),
                                child: Text(
                                  textAlign: TextAlign.start,
                                  "${item.target == "" || item.target == null ? 'N/A' : item.target ?? "NA"}/${item.transactionachieved == "" || item.transactionachieved == null ? 'N/A' : item.transactionachieved ?? "NA"}",
                                  style: GoogleFonts.lato(
                                      textStyle: TextStyle(
                                    color: hexToColor(item.trgtColourCode),
                                  )),
                                ),
                              ),
                              const Gap(8),
                              samppattiIndicator(
                                lableData: item.percentageChange.toString(),
                              )
                            ],
                          ),
                        )),
                        DataCell(Container(width: 100.px, child: Text(item.downMachines ?? "NA"))),
                        DataCell(Container(width: 100.px, child: Text(item.visitCompletion ?? "NA"))),
                        DataCell(Container(width: 100.px, child: Text(item.distanceCovered ?? "NA"))),
                        DataCell(
                          SizedBox(
                            width: 20.px,
                            child: InkWell(
                              child: SvgPicture.asset('assets/images/arrow.svg'),
                              onTap: () {
                                onCeClicked(state.cmSynopsisEntity!.cmSynopsisRes.indexOf(item), state: state, context: context);
                              },
                            ),
                          ),
                        ),
                      ]);
                }).toList()),
          ),
        ),
      );
    }

    return Container();
  }

  getColor({required String dataValue}) {
    if (dataValue.isNotEmpty) {
      String dummy = dataValue.replaceAll("%", "").trim();
      double value = double.parse(dummy);
      if (value < 92.00) {
        return ColorWrapper.primaryColor;
      } else if (value >= 92.00 && value < 95.00) {
        return AppColor.orangeFlagColor;
      } else if (value >= 95.00) {
        return AppColor.greenFlagColor;
      }
    } else {
      return ColorWrapper.primaryColor;
    }
  }

  travelStatus({String? travelStatus}) {
    Map<String, String> travelStatusMap = {
      'BIKE': 'assets/images/travel_by_bike.svg',
      'BUS': 'assets/images/travel_by_bus.svg',
      'COORDINATION': 'assets/images/cordination.svg',
      'TRAIN': 'assets/images/travel_by_train.svg',
      'WIP_AT_WORK': 'assets/images/wip_site.svg',
      'LEGAL_POLICE': 'assets/images/legal_police.svg',
      'CAB': 'assets/images/travel_by_auto_cab.svg',
    };

    return travelStatusMap[travelStatus];
  }

  List<double> getHeaderSpace(String? data) {
    Map<int, List<double>> listMap = {
      1: [-5, -5],
      2: [-10, -5],
      3: [-14, -8],
      4: [-18, -8],
      5: [-23, -13]
    };

    return listMap[data?.length] ?? [-5, -5];
  }

  Widget getSubHeaderColor(Widget icon) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 12.px,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [icon],
          ),
        ],
      ),
    );
  }

  Widget getSubHeaderText(String title, int index,
      {Color color = AppColor.blackColor, required DashboardState state, required BuildContext context}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Flexible(
          child: Tooltip(
            message: "double tap to copy",
            textAlign: TextAlign.right,
            preferBelow: false,
            excludeFromSemantics: false,
            verticalOffset: 10,
            child: InkWell(
              onTap: () {
                onCeClicked(index, state: state, context: context);
              },
              onDoubleTap: () {
                Clipboard.setData(ClipboardData(text: title));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Copied to clipboard')),
                );
              },
              child: Text('$title', textAlign: TextAlign.start, maxLines: 2, style: TextStyleWrapper.textStyle400(fontSize: 15.px, color: color)),
            ),
          ),
        ),
      ],
    );
  }

  onCeClicked(int index, {required DashboardState state, required BuildContext context}) {
    var userId = state.cmSynopsisEntity?.cmSynopsisRes[index].channelExecutiveName ?? "";
    print('Abhishek User Id >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$userId');
    SharedPrefUtils.saveString("ce_name", state.cmSynopsisEntity?.cmSynopsisRes[index].ceUserName ?? "");

    SharedPrefUtils.saveString("ceUserName", state.cmSynopsisEntity?.cmSynopsisRes[index].channelExecutiveName ?? "");

    // ref.watch(sideBarController).openIndex = 13;
    //
    // ref.watch(sideBarController).expOpen = 13;
    // ref.watch(sideBarController).showMenu = false;
    // ref.watch(sideBarController).notifyListeners();
    context.router
        .push(CeDetailsRoute(
            userId: state.cmSynopsisEntity?.cmSynopsisRes[index].ceUserName ?? "",
            name: state.cmSynopsisEntity?.cmSynopsisRes[index].channelExecutiveName ?? ""))
        .then((value) {
      context.read<DashBoardBloc>().add(CmSynopsisDataEvent());
    });

    // Navigator.of(context)
    //     .push(MaterialPageRoute(builder: (context) => CeDetailsScreen()))
    //     .then((value) {
    //   context.read<DashBoardBloc>().add(CmSynopsisDataEvent());
    // });
  }

  Widget getBottomWidget() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [getBottomRow(), getUpTimeStatus()],
    );
  }

  Widget getBottomRow() {
    final travelItems = [
      ["assets/images/cordination.svg", "Co-ordination"],
      ["assets/images/travel_by_bike.svg", "Travel by Bike"],
      ["assets/images/travel_by_bus.svg", "Travel by Bus"],
      ["assets/images/travel_by_train.svg", "Travel by Train"],
      ["assets/images/travel_by_auto_cab.svg", "Travel by Cab/Auto"],
      ["assets/images/wip_site.svg", "WIP at Site"],
      ["assets/images/legal_police.svg", "Legal/Police"],
    ];

    return SizedBox(
      width: 841.px,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Travel Status",
            style: GoogleFonts.lato(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.4,
              color: ColorWrapper.blackColor1,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: travelItems.map((item) => getNameIcon(item[0], item[1])).toList(),
          ),
        ],
      ),
    );
  }

  Widget getNameIcon(String assetName, String title) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(assetName, width: 13.75, height: 17.5),
        const SizedBox(width: 3),
        Text(
          title,
          style: GoogleFonts.lato(
            fontSize: 15,
            fontWeight: AppSize.fw400,
            color: const Color(0xFF737373),
            letterSpacing: -0.4.px,
          ),
        ),
      ],
    );
  }

  Widget getUpTimeStatus() {
    final uptimeItems = [
      <dynamic>["Above", AppColor.greenFlagColor, "95.00", "100.00"],
      <dynamic>["Near", AppColor.orangeFlagColor, "92.00", "94.99"],
      <dynamic>["Below", ColorWrapper.primaryColor, "00.00", "91.99"],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Uptime Status",
          style: GoogleFonts.lato(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
            color: ColorWrapper.onLayerPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 7,
          children: uptimeItems
              .map((item) => uptimeIconTile(
                    data: item[0],
                    color: item[1],
                    startingRange: item[2],
                    endingRange: item[3],
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget uptimeIconTile({
    required String data,
    required Color color,
    required String startingRange,
    required String endingRange,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset("assets/images/fire_image.svg", color: color),
            const SizedBox(width: 3),
            Text(
              data,
              style: GoogleFonts.lato(
                fontSize: 15,
                fontWeight: AppSize.fw400,
                letterSpacing: -0.4,
                color: const Color(0xFF737373),
              ),
            ),
          ],
        ),
        Text(
          "($endingRange - $startingRange)",
          style: GoogleFonts.lato(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.4,
            color: ColorWrapper.onLayerPrimary,
          ),
        ),
      ],
    );
  }

  Color hexToColor(String? hex) {
    if (hex == null || hex.isEmpty) return Colors.transparent;

    hex = hex.replaceFirst('#', '');
    if (hex.length == 6) hex = 'FF$hex'; // Add full opacity if missing

    try {
      return Color(int.parse('0x$hex'));
    } catch (_) {
      return Colors.transparent; // Fallback for invalid hex
    }
  }

  Widget samppattiIndicator({required String? lableData}) {
    // Fallback to 0 if either is null
    debugPrint("lableData ${lableData}");

    final bool isOverTarget = lableData?.contains("-") ?? false;

    final Color indicatorColor = !isOverTarget ? ColorWrapper.onLayerSuccess : ColorWrapper.onLayerDanger;

    final String assetPath = !isOverTarget ? "assets/images/up_arrow_green_icon.svg" : "assets/images/down_arrow_red_icon.svg";

    return Container(
      width: 61,
      height: 24,
      decoration: BoxDecoration(
        color: lableData == "null" ? ColorWrapper.unSelectedSidebarTabColor.withOpacity(0.1) : indicatorColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (lableData != "null") SvgPicture.asset(assetPath, height: 6.75, width: 6.75),
          if (lableData != "null") const SizedBox(width: 6),
          Text(
            lableData != "null" ? (lableData ?? "N/A") : "N/A",
            style: TextStyleWrapper.textStyle600(
              fontSize: 11.px,
              color: lableData == "null" ? ColorWrapper.unSelectedSidebarTabColor : indicatorColor,
            ),
          ),
        ],
      ),
    );
  }

  DataColumn buildColumn({
    required String title,
    double? width,
    double? height,
    VoidCallback? onTap,
  }) {
    final label = Text(
      title,
      style: GoogleFonts.lato(
        textStyle: TextStyle(
          fontSize: 15.px,
          fontWeight: AppSize.fw600,
          color: AppColor.blackColor,
          letterSpacing: -0.4,
        ),
      ),
      textAlign: TextAlign.start,
    );

    Widget content = label;

    if (onTap != null) {
      content = InkWell(onTap: onTap, child: label);
    }

    if (width != null || height != null) {
      content = Container(
        width: width,
        height: height,
        alignment: Alignment.centerLeft,
        child: content,
      );
    }

    return DataColumn(label: content);
  }

  DataCell commonDataCell({
    required double width,
    required Widget child,
  }) {
    return DataCell(
      Container(
        width: width,
        child: child,
      ),
    );
  }

  Widget titleWidget({required String? cesFirstName}) {
    return Row(children: [
      Expanded(
          child: Row(
        children: [
          Text(
            "Welcome back, ",
            style: GoogleFonts.lato(
              textStyle: const TextStyle(fontSize: 17, fontWeight: AppSize.fw400, color: AppColor.blackColor, letterSpacing: -0.4),
            ),
          ),
          Text(
            "${cesFirstName}",
            style: GoogleFonts.lato(
              textStyle: const TextStyle(fontSize: 17, fontWeight: AppSize.fw600, color: AppColor.redColor, letterSpacing: -0.4),
            ),
          ),
        ],
      )),
      //--------->Commenting widgets as mahesh sir and ravi sir suggested once API available update here.
      // Row(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     ElevatedButton(
      //         onPressed: () {
      //           if (!_isTimerRunning) {
      //             _startTimer();
      //           } else {
      //             _stopTimer();
      //           }
      //         },
      //         child: Text(
      //           _isTimerRunning
      //               ? "Disable Auto Refresh"
      //               : "Enable Auto Refresh",
      //           style: GoogleFonts.lato(
      //             textStyle: TextStyle(
      //               fontSize: 13,
      //               fontWeight: AppSize.fw400,
      //               color: _isTimerRunning ? AppColor.redColor : Colors.green,
      //             ),
      //           ),
      //         )),
      //     SizedBox(
      //       width: 20,
      //     ),
      //     Text(
      //       "Last Updated @ ",
      //       style: GoogleFonts.lato(
      //         textStyle: const TextStyle(
      //             fontSize: 13,
      //             fontWeight: AppSize.fw400,
      //             color: AppColor.blackColor,
      //             letterSpacing: -0.4),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.only(right:10.0),
      //       child: Text(
      //         "$lastUpadatedTime",
      //         style: GoogleFonts.lato(
      //           textStyle: const TextStyle(
      //               fontSize: 13,
      //               fontWeight: AppSize.fw400,
      //               color: AppColor.redColor,
      //               letterSpacing: -0.4),
      //         ),
      //       ),
      //     ),
      //   ],
      // )
    ]);
  }
}
