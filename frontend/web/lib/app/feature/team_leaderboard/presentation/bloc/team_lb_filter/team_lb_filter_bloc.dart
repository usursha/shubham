import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/use_cases/team_lb_filter_uc.dart';

part 'team_lb_filter_event.dart';
part 'team_lb_filter_state.dart';

class TeamLbFilterBloc extends Bloc<TeamLbFilterEvent, TeamLBFilterState> {
  final TeamLBFilterItemsUc teamLBFilterItemsUc;
  TeamLbFilterBloc({required this.teamLBFilterItemsUc})
      : super(TeamLBFilterState(startController: TextEditingController(), endController: TextEditingController())) {
    on<GetTeamLBFilterItemsEvent>(_getFilterItems);
  }

  void _getFilterItems(
    GetTeamLBFilterItemsEvent event,
    Emitter<TeamLBFilterState> emit,
  ) async {
    log("getSearchFilterItems in cubit Called");
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var response = await teamLBFilterItemsUc.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            status: BlocStatus.success,
            teamLBFilter: res,
          ));
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error getSearchFilterItems bloc: $e");
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
