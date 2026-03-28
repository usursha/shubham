import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/no_results_widget.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_filter/scorecard_filter_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/search_filter/search_filter_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_filter/team_lb_filter_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_list/team_lblist_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/incentive_reward_info.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/team_lb_filter_widget.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/team_leaderboard_search_filter.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/team_leaderboard_table.dart';

@RoutePage(name: "TeamLeaderBoardRoute")
class TeamLeaderboard extends StatefulWidget {
  const TeamLeaderboard({super.key});

  @override
  State<TeamLeaderboard> createState() => _TeamLeaderboardState();
}

class _TeamLeaderboardState extends State<TeamLeaderboard> {
  late TeamLBListBloc teamLBListBloc;

  late TeamLbFilterBloc teamLBFilterBloc;

  late SearchFilterBloc searchFilterBloc;

  @override
  void initState() {
    teamLBListBloc = TeamLBListBloc(teamLBListUc: serviceLocator());
    teamLBFilterBloc = TeamLbFilterBloc(teamLBFilterItemsUc: serviceLocator());
    searchFilterBloc = SearchFilterBloc(teamLBSearchFilterUc: serviceLocator());

    super.initState();
  }

  TeamLBFilterState? teamLBFilterState;

  SearchFilterState? searchFilterState;

  void _tryDispatchEvent() {
    if (teamLBFilterState != null && searchFilterState != null) {
      teamLBListBloc.add(const GetTeamLBListEvent());

      // Optional: reset if it's one-time
      teamLBFilterState = null;
      searchFilterState = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => teamLBListBloc,
        ),
        BlocProvider(
          create: (context) => teamLBFilterBloc..add(const GetTeamLBFilterItemsEvent()),
        ),
        BlocProvider(
          create: (context) => searchFilterBloc..add(const GetSearchFilterItemsEvent()),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<TeamLbFilterBloc, TeamLBFilterState>(
            listener: (context, state) {
              if (state.status == BlocStatus.success) {
                teamLBFilterState = state;
                var min = state.teamLBFilter!.targetRange.minAchieved.toDouble();
                var max = state.teamLBFilter!.targetRange.maxAchieved.toDouble();
                teamLBListBloc.filterVars.selectedRangeValues.value = RangeValues(min, max);
                teamLBListBloc.filterVars.selectedSortId.value =
                    state.teamLBFilter!.sortFilterData.first.sortId.toInt();

                _tryDispatchEvent();
              }
            },
          ),
          BlocListener<SearchFilterBloc, SearchFilterState>(
            listener: (context, state) {
              if (state.status == BlocStatus.success) {
                searchFilterState = state;
                teamLBListBloc.selectedDate.value = state.searchFilter!.monthYearList.first.monthYear;
                teamLBListBloc.selectedCe.value = state.searchFilter!.ceList.first.ceUserId;
                _tryDispatchEvent();
              }
            },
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
                        Text(
                          "Team Leaderboard",
                          style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                        ),
                        const Gap(4),
                        Text(
                          "Track and compare your team’s performance in real time — recognize top contributors, identify growth opportunities, and drive team excellence.",
                          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                        ),
                        const Gap(24),

                        TeamLeaderboardSearchFilter(
                          teamLBListBloc: teamLBListBloc,
                        ),
                        const Gap(24),

                        /// filter button
                        const TeamLbFilterWidget(),

                        const Gap(8),

                        const IncentiveRewardInfo(),
                        const Gap(8),

                        BlocBuilderWrapper<TeamLBListBloc, TeamLBListState>(
                          onSuccess: (context, state) {
                            var listItem = teamLBListBloc.searchController.text.trim().isEmpty
                                ? state.teamLBList
                                : state.searchedList;

                            if (listItem.isEmpty) {
                              return Center(
                                  child: ConstrainedBox(
                                      constraints: const BoxConstraints(maxHeight: 410),
                                      child: const NoResultsWidget()));
                            }

                            return TeamLeaderboardTable(
                              headers: const [
                                'Rank',
                                'All India Rank',
                                'Full Name',
                                'Target Achieved',
                                'Reward*',
                                'Location',
                                ''
                              ],
                              constraints: const [
                                150,
                                150,
                                250,
                                200,
                                200,
                                250,
                                100,
                              ],
                            );
                          },
                        )
                      ],
                    ),
                  ),
                ),
              );
            }),
      ),
    );
  }
}
