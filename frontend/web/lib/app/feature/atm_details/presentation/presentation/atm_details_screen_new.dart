import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/segment_control_wrapper/web_segmented_control_wrapper.dart';
import 'package:flutter_framework/app/feature/web_charts/mtd_uptime_chart/mtd_uptime_chart.dart';
import 'package:flutter_framework/app/feature/web_charts/ticket_raised_chart/ticket_raised_graph.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_event.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details_status_chart_bloc/atm_details_status_chart_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/presentation/details_tab_screen.dart';
import 'package:ops360/app/feature/atm_details/presentation/presentation/gallery_tab_screen.dart';
import 'package:ops360/app/feature/atm_details/presentation/presentation/tickets_tab_screen.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/atm_details_gallery_filter_dialog.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/atm_details_status_list.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/ticket_details_list_item.dart';
import 'package:ops360/commons/images/images.dart';

@RoutePage()
class AtmDetailsScreenNew extends StatefulWidget {
  final String atmId;
  final String nameOfCE;

  const AtmDetailsScreenNew({
    super.key,
    @queryParam this.atmId = '',
    @queryParam this.nameOfCE = '',
  });

  @override
  State<AtmDetailsScreenNew> createState() => _AtmDetailsScreenNewState();
}

class _AtmDetailsScreenNewState extends State<AtmDetailsScreenNew> {
  final searchController = TextEditingController();
  final atmDetailsBloc = AtmDetailsBloc(
      getTicketFiltersUC: serviceLocator(),
      getTicketResponseUC: serviceLocator(),
      getATMTicketsSearchList: serviceLocator(),
      imageVideoUseCaseOld: serviceLocator(),
      getAtmDetailsUC: serviceLocator(),
      getADGalleryFilterDataUC: serviceLocator(),
      getADGalleryImageDetailsRemarksDatesUC: serviceLocator(),
      getADGalleryImageDetailsUC: serviceLocator(),
      getADGalleryImageListUC: serviceLocator());
  final PageController pageController = PageController(initialPage: kDebugMode ? 2 : 0, keepPage: true);

  late AtmDetailsStatusChartBloc atmDetailsStatusChartBloc;

  @override
  void initState() {
    atmDetailsBloc
      ..add(SetAtmIdAndUserName(atmId: widget.atmId, username: widget.nameOfCE))
      ..add(ChangeTabEvent(tabIndex: kDebugMode ? 2 : 0))
      ..add(GetAtmDetailsEvent())
      ..add(GetADFilterDataEvent(atmId: widget.atmId))
      ..add(GetADGalleryImageListEvent());

    atmDetailsStatusChartBloc = AtmDetailsStatusChartBloc(
        getMTDUptimeChartUC: serviceLocator(),
        getTicketRaisedChartUC: serviceLocator(),
        statusAndDownTimeUC: serviceLocator());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => atmDetailsBloc
            ..add(GetFiltersEvent(widget.atmId))
            ..add(GetATMTickets(widget.atmId))
            ..add(GetATMTicketsSearchList(widget.atmId)),
        ),
        BlocProvider(
          create: (context) => atmDetailsStatusChartBloc
            ..add(GetADMTDUptimeChartEvent(widget.atmId))
            ..add(GetADTicketRaisedChartEvent(widget.atmId))
            ..add(GetStatusAndDownTimeEvent(widget.atmId)),
        ),
      ],
      child: Scaffold(
        backgroundColor: ColorWrapper.backgroundColor,
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 44, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () => context.router.navigate(const IndexOfAtmNewRoute()),
                    child: Text(
                      "Index of ATMs",
                      style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.breadCrumbsColor),
                    ),
                  ),
                  SvgPicture.asset(Images.arrowOutlineRight),
                ],
              ),
              const Gap(24),
              AtmDetailsStatusList(
                atmId: widget.atmId,
              ),
              const Gap(20),
              Row(
                spacing: 16,
                children: [
                  BlocBuilderWrapper<AtmDetailsStatusChartBloc, AtmDetailsStatusChartState>(
                    customStatusExtractor: (state) => state.mtdUptimeStatus,
                    buildWhen: (previous, current) =>
                        previous.mtdUptimeStatus != current.mtdUptimeStatus ||
                        previous.selectedBank != current.selectedBank,
                    overrideBuild: (context, state) {
                      return MtdUptimeGraphWidget(
                          isLoading: state.mtdUptimeStatus.isLoading || state.mtdUptimeStatus.isInitial,
                          lastUpdated: state.selectedBankModel?.dateTime ?? '',
                          showSlider: true,
                          dropdownItems: (state.mtdUptime == null ? [] : [state.mtdUptime!])
                              .map<String>((e) => e.bankName)
                              .toList(),
                          selectedValue: state.selectedBank,
                          isEnabled: false,
                          onDropdownChanged: (value) {
                            var selected = [state.mtdUptime!].firstWhere((e) => e.bankName == value);
                            atmDetailsStatusChartBloc.add(OnUptimeBankSelectEvent(selected));
                            if (kDebugMode) {
                              print("selected ${selected.toJson()}");
                              print("selected Value $value");
                            }
                          },
                          sliderValue: state.selectedBankModel?.mtdUptime.toDouble() ?? 0,
                          mtdUptimeResponse: (state.mtdUptime == null ? [] : [state.mtdUptime!])
                              .map((e) => MtdModel(
                                  bankName: e.bankName, mtdData: e.mtdUptime.toDouble(), lastUpdatedAt: e.dateTime))
                              .toList());
                    },
                  ),
                  BlocBuilderWrapper<AtmDetailsStatusChartBloc, AtmDetailsStatusChartState>(
                    buildWhen: (previous, current) => previous.ticketRaisedStatus != current.ticketRaisedStatus,
                    customStatusExtractor: (state) => state.ticketRaisedStatus,
                    overrideBuild: (context, state) {
                      return TicketRaisedGraph(
                          // isExpanded: true,
                          isLoading: state.ticketRaisedStatus.isLoading || state.ticketRaisedStatus.isInitial,
                          ticketList: state.ticketRaisedList
                              .map((e) =>
                                  TicketDataModel(ticketType: e.title, ticketColor: e.color, ticketData: e.value))
                              .toList());
                    },
                  ),
                ],
              ),
              const Gap(24),
              BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
                  bloc: atmDetailsBloc,
                  buildWhen: (previous, current) =>
                      previous.tabIndex != current.tabIndex || previous.ticketView != current.ticketView,
                  builder: (context, state) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        WebSegmentControlWrapper(
                          index: state.tabIndex,
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 58),
                          backgroundColor: ColorWrapper.onLayerInverse,
                          onChange: (int? value) {
                            print(value);
                            if (value != null) {
                              atmDetailsBloc.add(ChangeTabEvent(tabIndex: value));
                              pageController.animateToPage(value, // Use animateToPage
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeIn);
                            }
                          },
                          children: [
                            WebSegmentItem(count: 0, isBadge: false, title: "Details"),
                            WebSegmentItem(count: 0, isBadge: false, title: "Tickets"),
                            WebSegmentItem(count: 0, isBadge: false, title: "Gallery"),
                          ],
                        ),

                        /// if selected is details tab
                        // if (state.tabIndex == 0)
                        //   WebDropdownWrapper(
                        //     value: "Site Details",
                        //     items: ["Site Details", "Customer Details", "Project Details", "Machine Details"]
                        //         .map((e) => DropdownMenuItem(
                        //               child: Text('$e'),
                        //               value: e,
                        //             ))
                        //         .toList(),
                        //     onChanged: (value) {},
                        //   ),

                        /// if selected is tickets tab
                        if (state.tabIndex == 1)
                          WebSegmentControlWrapper(
                              backgroundColor: ColorWrapper.onLayerInverse,
                              height: 44,
                              imageMargin: EdgeInsets.zero,
                              selectedThumbColor: Colors.transparent,
                              unselectedTextColor: ColorWrapper.disableControlColor,
                              selectedTextColor: ColorWrapper.controlColor,
                              children: [
                                WebSegmentItem(count: 0, isBadge: false, image: Images.listViewIcon),
                                WebSegmentItem(count: 0, isBadge: false, image: Images.gridViewIcon),
                              ],
                              enableBorder: true,
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              borderColor: ColorWrapper.borderColor,
                              enableBadge: false,
                              enableCount: false,
                              index: state.ticketView.index,
                              onChange: (value) {
                                print(value);
                                if (value != null) {
                                  atmDetailsBloc.add(ChangeTicketViewEvent(ticketView: TicketView.fromIndex(value)));
                                }
                              }),
                        if (state.tabIndex == 2)
                          Row(
                            spacing: 8,
                            children: [
                              BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
                                builder: (context, state) {
                                  return FilterButtonWidget(
                                    filterCount: state.adgFilterVars.appliedFilterCount,
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (ctx) {
                                          return AlertDialog(
                                            contentPadding: EdgeInsets.zero,
                                            backgroundColor: ColorWrapper.whiteColor,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                            content: BlocProvider.value(
                                              value: atmDetailsBloc,
                                              child: AtmDetailsGalleryFilterDialog(
                                                filterVarsTemp: state.adgFilterVars.copyWith(),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                              BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
                                customStatusExtractor: (state) => state.galleryImageListStatus,
                                overrideBuild: (context, state) {
                                  return AutocompleteTextFieldWrapper(
                                      inputFormatters: [],
                                      suffixWidget: state.galleryImageListStatus.isLoading ||
                                              state.galleryImageListStatus.isInitial
                                          ? const Center(child: SmallCircularLoader())
                                          : null,
                                      items: state.imageModelList.map((e) {
                                        return DropdownModel(title: e.ticketNumber, value: e.ticketNumber);
                                      }).toList(),
                                      onChanged: (value) {
                                        searchController.text = value.value;
                                        atmDetailsBloc.add(GetADGallerySearchEvent(search: value.value));
                                      },
                                      onFieldSubmitted: (value) {
                                        searchController.text = value;
                                        atmDetailsBloc.add(GetADGallerySearchEvent(search: value));
                                      },
                                      controller: searchController);
                                },
                              )
                            ],
                          ),
                      ],
                    );
                  }),
              const Gap(16),
              Expanded(
                child: PageView(
                  controller: pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    const DetailsTabScreen(),
                    TicketsTabScreen(
                      atmId: widget.atmId,
                    ),
                    GalleryTabScreen(
                      atmDetailsBloc: atmDetailsBloc,
                      atmId: widget.atmId,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
