import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/search_filter/search_filter_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_list/team_lblist_bloc.dart';

class TeamLeaderboardSearchFilter extends StatelessWidget {
  final TeamLBListBloc teamLBListBloc;

  TeamLeaderboardSearchFilter({super.key, required this.teamLBListBloc});

  @override
  Widget build(BuildContext context) {
    var searchFilterBloc = context.read<SearchFilterBloc>();
    return BlocListener<SearchFilterBloc, SearchFilterState>(
      listener: (context, state) {
        if (state.status == BlocStatus.success) {
          searchFilterBloc.selectedDateLocal.value = state.searchFilter!.monthYearList.first.monthYear;
          searchFilterBloc.selectedCeLocal.value = state.searchFilter!.ceList.first.ceUserId;
        }
      },
      child: BlocBuilderWrapper<SearchFilterBloc, SearchFilterState>(
        onSuccess: (context, state) {
          return Container(
            width: double.maxFinite,
            constraints: const BoxConstraints(maxHeight: 158, maxWidth: double.maxFinite),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: ColorWrapper.layerLevel1,
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 16,
                  children: [
                    ValueListenableBuilder(
                        valueListenable: searchFilterBloc.selectedDateLocal,
                        builder: (context, selectedDateLocalVal, child) {
                          return WebDropdownWrapper(
                            label: "Month*",
                            value: selectedDateLocalVal,
                            items: state.searchFilter!.monthYearList
                                .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                      value: e.monthYear,
                                      child: Text(e.monthYear),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              searchFilterBloc.selectedDateLocal.value = value;
                            },
                          );
                        }),
                    ValueListenableBuilder(
                        valueListenable: searchFilterBloc.selectedCeLocal,
                        builder: (context, selectedCeLocalValue, child) {
                          return WebDropdownWrapper(
                            value: selectedCeLocalValue,
                            label: "Channel Executive",
                            items: state.searchFilter!.ceList
                                .map<DropdownMenuItem>((e) => DropdownMenuItem(
                                      value: e.ceUserId,
                                      child: Text(e.fullName),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              searchFilterBloc.selectedCeLocal.value = value;
                            },
                          );
                        }),
                  ],
                ),
                Row(
                  spacing: 16,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlineButtonWrapper(
                      text: "Reset",
                      onTap: () {
                        teamLBListBloc.selectedDate.value = state.searchFilter!.monthYearList.first.monthYear;
                        teamLBListBloc.selectedCe.value = state.searchFilter!.ceList.first.ceUserId;
                        searchFilterBloc.selectedDateLocal.value = teamLBListBloc.selectedDate.value;
                        searchFilterBloc.selectedCeLocal.value = teamLBListBloc.selectedCe.value;
                        teamLBListBloc.searchController.clear();

                        teamLBListBloc.add(const GetTeamLBListEvent());
                      },
                    ),
                    ButtonWrapper(
                      text: "Search",
                      onTap: () {
                        teamLBListBloc.selectedDate.value = searchFilterBloc.selectedDateLocal.value;
                        teamLBListBloc.selectedCe.value = searchFilterBloc.selectedCeLocal.value;
                        teamLBListBloc.searchController.clear();
                        teamLBListBloc.add(const GetTeamLBListEvent());
                      },
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
