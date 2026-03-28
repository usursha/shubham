import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/total_team_members_uc.dart';

part 'team_size_event.dart';
part 'team_size_state.dart';

class TeamSizeBloc extends Bloc<TeamSizeEvent, TeamSizeState> {
  TotalTeamMembersUc totalTeamMembersUc;
  TeamSizeBloc({required this.totalTeamMembersUc}) : super(const TeamSizeState(status: BlocStatus.initial)) {
    on<GetTotalTeamMembersEvent>(_getTotalTeamMembers);
  }

  void _getTotalTeamMembers(
    GetTotalTeamMembersEvent event,
    Emitter<TeamSizeState> emit,
  ) async {
    log("getTotalTeamMembers in cubit Called");
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var response = await totalTeamMembersUc.call(params: UseCaseRequestModel());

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
            totalTeamMembers: res,
          ));
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error getTotalTeamMembers bloc: $e");
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
