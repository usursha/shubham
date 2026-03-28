import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/config/consts/framework_consts.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/search_bar_wrapper/search_bar_wrapper.dart';
import 'package:flutter_framework/app/feature/segment_control_wrapper/web_segmented_control_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/reset_mapping_bloc/reset_mapping_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/temp_mapping_bloc/temp_mapping_bloc_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/pages/extend_temp_mapping_page.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/active_leaves_list.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/expiring_temp_mapping_filter_dialog.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/upcomming_leaves_list.dart';

@RoutePage(name: "ExpiringTempMappingRoute")
class ExpiringTempMappingPage extends StatefulWidget {
  const ExpiringTempMappingPage({super.key});

  @override
  State<ExpiringTempMappingPage> createState() => _ExpiringTempMappingPageState();
}

class _ExpiringTempMappingPageState extends State<ExpiringTempMappingPage> {
  late TempMappingBloc tempMappingBlocBloc;
  late ResetMappingBloc resetMappingBloc;
  int selectedTab = 0;
  TextEditingController activeLeaveSearchController = TextEditingController();
  TextEditingController upcomingLeaveSearchController = TextEditingController();

  @override
  void initState() {
    tempMappingBlocBloc = TempMappingBloc(
        upcommingLeavesUsecase: serviceLocator(),
        activeLeavesUsecase: serviceLocator(),
        getFiltersUsecase: serviceLocator(),
        getMappedAtmUsecase: serviceLocator())
      ..add(const GetActiveLeavesEvent())
      ..add(const GetUpcommingLeavesEvent())
      ..add(const GetFiltersEvent())
      ..add(const GetAtmMappingEvent());

    resetMappingBloc = serviceLocator<ResetMappingBloc>()..add(const GetReasonsForResetMapping());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => tempMappingBlocBloc,
        ),
        BlocProvider(
          create: (context) => resetMappingBloc,
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return Scaffold(
            backgroundColor: ColorWrapper.backgroundColor,
            body: Padding(
              padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Manage Temporary Channel Executive Mapping",
                        style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                      ),
                      Row(
                        children: [
                          Text(
                            'Leave Listed CE\'s: ',
                            style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerTertiary),
                          ),
                          BlocBuilder<TempMappingBloc, TempMappingState>(
                            builder: (context, state) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 10.0),
                                child: Text(
                                  '${(state.upcommingLeaveEntity?.ucommingLeaveModel.length ?? 0) + (state.activeLeaveEntity?.activeLeaves.length ?? 0)}',
                                  style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive),
                                ),
                              );
                            },
                          ),
                        ],
                      )
                    ],
                  ),
                  const Gap(4),
                  Text(
                    "Assign and track temporary channel executives mapped to ATMs during leaves or unavailability.",
                    style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                  ),
                  const Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BlocBuilder<TempMappingBloc, TempMappingState>(
                        builder: (context, state) {
                          return WebSegmentControlWrapper(
                              enableBadge: true,
                              enableCount: true,
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
                              selectedThumbColor: ColorWrapper.activePressedBackgroundColor,
                              children: [
                                WebSegmentItem(
                                    title: "Upcoming Leaves", count: state.upcommingLeaveEntity?.ucommingLeaveModel.length ?? 0, isBadge: true),
                                WebSegmentItem(title: "Active Leaves", count: state.activeLeaveEntity?.activeLeaves.length ?? 0, isBadge: true),
                              ],
                              index: selectedTab,
                              onChange: (value) {
                                setState(() {
                                  selectedTab = value ?? 0;
                                });
                                // indexOfTicketsListBloc.add(LoadSearchSuggestionEvent(isOpenTicket: value == 0 ? true : false));
                              });
                        },
                      ),
                    ],
                  ),
                  const Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          BlocBuilder<TempMappingBloc, TempMappingState>(
                            builder: (context, state) {
                              return FilterButtonWidget(
                                  filterCount: selectedTab == 0
                                      ? state.selectedFilterModelUpcoming?.appliedFilterCount ?? 0
                                      : state.selectedFilterModelActive?.appliedFilterCount ?? 0,
                                  onTap: () {
                                    // showComingSoonDialog(context);
                                    showDialog(
                                      context: context,
                                      builder: (dialogContext) {
                                        return BlocProvider.value(
                                          value: context.read<TempMappingBloc>(), // reuse the existing bloc
                                          child: AlertDialog(
                                            contentPadding: EdgeInsets.zero,
                                            backgroundColor: ColorWrapper.whiteColor,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                            content: ExpiringTempMappingFilterDialog(
                                              filter: selectedTab == 0 ? state.selectedFilterModelUpcoming : state.selectedFilterModelActive,
                                              isUpcoming: selectedTab == 0,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  });
                            },
                          ),
                          const Gap(8),
                          BlocBuilder<TempMappingBloc, TempMappingState>(
                            builder: (context, state) {
                              if (state.activeLeavesStatus == BlocStatus.loading || state.upcommingLeavesStatus == BlocStatus.loading) {
                                return const SizedBox();
                              }
                              return AutocompleteTextFieldWrapper(
                                hintText: "Search",
                                controller: selectedTab == 0 ? upcomingLeaveSearchController : activeLeaveSearchController,
                                // enableSearchIcon: true,
                                // enableMicIcon: true,
                                // enableCancelButton: true,
                                // enableCancelText: false,
                                // package: FrameworkConsts.packageName,
                                // backgroundColor: ColorWrapper.whiteColor,
                                // onSubmitted: (value) {
                                //   if (state.activeLeavesStatus == BlocStatus.loading || state.upcommingLeavesStatus == BlocStatus.loading) return;
                                //   tempMappingBlocBloc.add(SearchEvent(query: value));
                                // },
                                // onChange: (value) {
                                //   if (state.activeLeavesStatus == BlocStatus.loading || state.upcommingLeavesStatus == BlocStatus.loading) return;
                                //   tempMappingBlocBloc.add(SearchEvent(query: value));
                                // },

                                items: selectedTab == 0
                                    ? state.upcommingLeaveEntity?.ucommingLeaveModel
                                            .map((e) => DropdownModel(
                                                  title: e.name,
                                                  value: e.name,
                                                ))
                                            .toList() ??
                                        []
                                    : state.activeLeaveEntity?.activeLeaves
                                            .map((e) => DropdownModel(
                                                  title: e.name,
                                                  value: e.name,
                                                ))
                                            .toList() ??
                                        [],
                                onChanged: (DropdownModel e) {
                                  tempMappingBlocBloc.add(SearchEvent(query: e.value, isUpcomming: selectedTab == 0));
                                },
                                onFieldSubmitted: (value) {
                                  tempMappingBlocBloc.add(SearchEvent(query: value, isUpcomming: selectedTab == 0));
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Gap(16),
                  Expanded(
                    child: SizedBox(
                      width: 100.w,
                      child: selectedTab == 0 ? const UpcommingLeavesList() : ActiveLeaveGrid(),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
