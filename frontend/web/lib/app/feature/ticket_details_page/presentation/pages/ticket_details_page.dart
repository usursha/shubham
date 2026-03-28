import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/segment_control_wrapper/web_segmented_control_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/mtd_uptime_graph_widget.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/dashbboard/data/models/mtd_uptime_response.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/atm_details_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/down_time_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/location_details_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/ticket_details_allocation_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/ticket_details_gallery_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/ticket_details_tab_child_widget.dart';

@RoutePage(name: "TicketDetailsPageRoute")
class TicketDetailsPage extends StatefulWidget {
  final String ticketNo;
  final String atmId;

  const TicketDetailsPage({super.key, this.ticketNo = "", this.atmId = ""});

  @override
  State<TicketDetailsPage> createState() => _TicketDetailsPageState();
}

class _TicketDetailsPageState extends State<TicketDetailsPage> {
  late TicketDetailsBloc ticketDetailsBloc;
  int selectedTab = 0;
  List<Widget> widgetList = [];
  String ticketNo = "", atmId = "";
  @override
  void initState() {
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
      ticketNo = await SharedPrefUtils.getString("ticket_details_ticket_no") ?? "";
      atmId = await SharedPrefUtils.getString("ticket_details_atm_no") ?? "";
    }
    widgetList = [
      TicketDetailsTabChildWidget(
        ticketDetailsBloc: ticketDetailsBloc,
        atmNo: atmId,
        ticketNo: ticketNo,
      ),
      const TicketDetailsGalleryWidget(),
      const TicketDetailsAllocationWidget(),
    ];
    ticketDetailsBloc
      ..add(LoadTicketDetailsEvent(ticketNo: ticketNo, atmId: atmId))
      ..add(LoadDownTimeDataEvent(ticketNo: ticketNo, atmId: atmId))
      ..add(LoadMtdUptimeDataEvent(atmId: atmId))
      ..add(LoadGalleryDataEvent(ticketNo: ticketNo))
      ..add(LoadATMLocationDetailsEvent(ticketNo: ticketNo, atmNo: atmId))
      // ..add(const LoadBroadCategoryEvent())
      // ..add(const LoadSubCallTypeEvent())
      // ..add(const LoadCustomerRemarkEvent())
      ..add(LoadAllocationDataEvent(atmId: atmId, ticketNo: ticketNo));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ticketDetailsBloc,
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return Scaffold(
            backgroundColor: ColorWrapper.backgroundColor,
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Ticket Details | $ticketNo",
                          style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                        ),
                        Row(
                          children: [
                            Text(
                              "Last Updated : ",
                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 10.0),
                              child: Text(
                                "28 Jan 24, 09:30 AM",
                                style:
                                    TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    const Gap(4),
                    Text(
                      "Monitor ticket progress, assess resolution timelines, and support team accountability.",
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                    ),
                    const Gap(16),
                    Row(
                      children: [
                        const DownTimeWidget(),
                        const Gap(16),
                        BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
                          builder: (context, state) {
                            return MtdUptimeGraphWidget(
                                height: 230,
                                width: 310,
                                isLoading: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial,
                                lastUpdated: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial
                                    ? ""
                                    : state.mtdUptimeEntity == null
                                        ? ""
                                        : state.mtdUptimeEntity!.mtdUptimeResponseModel.dateTime,
                                dropdownItems: [
                                  state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial
                                      ? ""
                                      : state.mtdUptimeEntity == null
                                          ? ""
                                          : state.mtdUptimeEntity!.mtdUptimeResponseModel.bankName
                                ],
                                selectedValue: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial
                                    ? ""
                                    : state.mtdUptimeEntity == null
                                        ? ""
                                        : state.mtdUptimeEntity!.mtdUptimeResponseModel.bankName,
                                onDropdownChanged: (value) {},
                                sliderValue: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial
                                    ? 0
                                    : state.mtdUptimeEntity == null
                                        ? 0
                                        : state.mtdUptimeEntity!.mtdUptimeResponseModel.mtdUptime.toDouble(),
                                showSlider: true,
                                mtdUptimeResponse: [
                                  CmWiseBankList(
                                    srNo: 1,
                                    dateTime: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial
                                        ? ""
                                        : state.mtdUptimeEntity == null
                                            ? ""
                                            : state.mtdUptimeEntity!.mtdUptimeResponseModel.dateTime,
                                    bankName: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial
                                        ? ""
                                        : state.mtdUptimeEntity == null
                                            ? ""
                                            : state.mtdUptimeEntity!.mtdUptimeResponseModel.bankName,
                                    mtdUptime: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial
                                        ? 0
                                        : state.mtdUptimeEntity == null
                                            ? 0
                                            : state.mtdUptimeEntity!.mtdUptimeResponseModel.mtdUptime.toDouble(),
                                  )
                                ]);
                          },
                        )
                      ],
                    ),
                    const Gap(16),
                    Text(
                      "*You can click on any chart to expand it for a more detailed view.",
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.chartIndigo),
                    ),
                    const Gap(16),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        AtmDetailsWidget(
                          width: 30.w,
                        ),
                        const Gap(16),
                        LocationDetailsWidget(
                          width: 62.w,
                        ),
                      ],
                    ),
                    const Gap(16),
                    WebSegmentControlWrapper(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                        children: [
                          WebSegmentItem(title: "  Ticket Details  "),
                          WebSegmentItem(title: "     Gallery      "),
                          WebSegmentItem(title: "Allocation Details"),
                        ],
                        index: selectedTab,
                        onChange: (value) {
                          setState(() {
                            selectedTab = value!;
                          });
                        }),
                    const Gap(16),
                    widgetList[selectedTab],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
