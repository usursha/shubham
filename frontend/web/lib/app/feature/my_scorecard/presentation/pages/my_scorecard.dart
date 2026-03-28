import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_filter/scorecard_filter_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_list/scorecard_list_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/team_size/team_size_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/widgets/financial_year_widget.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/widgets/scorecard_filter.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/widgets/scorecard_table.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/widgets/team_size_widget.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/incentive_reward_info.dart';

@RoutePage(name: "MyScoreboardRoute")
class MyScorecard extends StatefulWidget {
  const MyScorecard({super.key});

  @override
  State<MyScorecard> createState() => _MyScorecardState();
}

class _MyScorecardState extends State<MyScorecard> {
  late TeamSizeBloc teamSizeBloc;
  late ScorecardFilterBloc scorecardFilterBloc;
  late ScorecardListBloc scorecardListBloc;

  @override
  void initState() {
    teamSizeBloc = TeamSizeBloc(totalTeamMembersUc: serviceLocator());
    scorecardFilterBloc = ScorecardFilterBloc(scorecardFilterItemsUc: serviceLocator());
    scorecardListBloc = ScorecardListBloc(scorecardListUc: serviceLocator());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => teamSizeBloc..add(const GetTotalTeamMembersEvent()),
        ),
        BlocProvider(
          create: (context) => scorecardFilterBloc..add(const GetFilterItemsEvent()),
        ),
        BlocProvider(
          create: (context) => scorecardListBloc,
        ),
      ],
      child: BlocListener<ScorecardFilterBloc, ScorecardFilterState>(
        listener: (context, state) {
          if (state.status == BlocStatus.success) {
            var min = state.scoreCardFilter!.minMaxValues.minAchieved.toDouble();
            var max = state.scoreCardFilter!.minMaxValues.maxAchieved.toDouble();
            scorecardListBloc.filterVars.selectedRangeValues.value = RangeValues(min, max);
            scorecardListBloc.filterVars.selectedSortId.value = state.scoreCardFilter!.sortingData.first.sortId.toInt();
            scorecardListBloc.selectedYearId.value = state.scoreCardFilter!.financialYearSummaries.first.yearId.toInt();

            scorecardListBloc.add(const GetListEvent());
            log("successful fetched filter data ${state.scoreCardFilter?.userIncentives}");
          }
        },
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
                          "My Scorecard",
                          style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                        ),
                        const TeamSizeWidget(),
                      ],
                    ),
                    const Gap(4),

                    Text(
                      "Review your individual performance metrics, monitor progress toward goals, and stay aligned with leadership expectations.",
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                    ),
                    const Gap(24),

                    Text('Select Financial Year',
                        style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14)),
                    const FinancialYearWidget(),
                    const Gap(16),

                    /// filter button
                    BlocBuilder<ScorecardListBloc, ScorecardListState>(
                      builder: (context, state) {
                        return FilterButtonWidget(
                          filterCount: scorecardListBloc.filterVars.selectedFilterCount.value,
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  contentPadding: EdgeInsets.zero,
                                  backgroundColor: ColorWrapper.whiteColor,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  content: MultiBlocProvider(
                                    providers: [
                                      BlocProvider.value(
                                        value: scorecardListBloc,
                                      ),
                                      BlocProvider.value(
                                        value: scorecardFilterBloc,
                                      ),
                                    ],
                                    child: ScorecardFilterWidget(
                                      filterVarsTemp: scorecardListBloc.filterVars.copyWith(),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    const Gap(8),

                    const IncentiveRewardInfo(),
                    const Gap(8),

                    Flexible(
                      child: ScorecardTable(
                        headers: const [
                          'Year',
                          'Month',
                          'Rank*',
                          'All India Rank**',
                          'Target Achieved',
                          'Reward*',
                        ],
                        constraints: const [150, 150, 200, 200, 200, 200],
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
