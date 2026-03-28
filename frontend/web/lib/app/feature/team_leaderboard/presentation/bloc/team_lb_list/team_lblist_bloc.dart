import 'dart:convert';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/entities/filter_vars.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_list_model.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/entities/team_lb_list_request.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/use_cases/team_lb_list_uc.dart';

part 'team_lblist_event.dart';
part 'team_lblist_state.dart';

class TeamLBListBloc extends Bloc<TeamLBListEvent, TeamLBListState> {
  final TeamLBListUc teamLBListUc;
  TeamLBListBloc({required this.teamLBListUc}) : super(const TeamLBListState()) {
    on<GetTeamLBListEvent>((getTeamLeaderboardList));
    on<OnSearchEvent>((onSearch));
  }

  FilterVars filterVars = FilterVars(
    selectedRangeValues: ValueNotifier(const RangeValues(0, 100)),
    selectedSortId: ValueNotifier(0),
    selectedFilterCount: ValueNotifier(0),
  );

  final ValueNotifier<String?> selectedDate = ValueNotifier(null);
  final ValueNotifier<String?> selectedCe = ValueNotifier(null);

  // final ValueNotifier<int> selectedFilterCount = ValueNotifier(0);

  var searchController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();

  void getTeamLeaderboardList(
    GetTeamLBListEvent event,
    Emitter<TeamLBListState> emit,
  ) async {
    try {
      log("getTeamLeaderboardList called");
      emit.call(state.copyWith(status: BlocStatus.loading));

      var entity = TeamLbListRequest(
        username: selectedCe.value ?? '',
        paramMonthYear: selectedDate.value ?? '',
        sortTypeId: filterVars.selectedSortId.value,
        targetAchievedMin: filterVars.selectedRangeValues.value.start.toInt(),
        targetAchievedMax: filterVars.selectedRangeValues.value.end.toInt(),
      );

      var response = await teamLBListUc.call(params: UseCaseRequestModel(body: jsonEncode(entity.toJson())));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          List<TeamLBList>? result = List.from(res);
          if (searchController.text.isNotEmpty) {
            result = result.where((e) => e.userDisplayName.contains(searchController.text)).toList();
          }
          emit.call(state.copyWith(status: BlocStatus.success, teamLBList: res, searchedList: result));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void onSearch(
    OnSearchEvent event,
    Emitter<TeamLBListState> emit,
  ) async {
    try {
      log("onSearchChanged called - ${event.search}");
      emit.call(state.copyWith(status: BlocStatus.loading));

      var searchedList =
          state.teamLBList.where((e) => e.userDisplayName.toLowerCase().contains(event.search.toLowerCase())).toList();

      // print("Searched List - ${searchedList.map((e) => e.userDisplayName).toList()}");

      emit.call(state.copyWith(
        status: BlocStatus.success,
        searchedList: searchedList,
      ));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
