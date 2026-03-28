import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/entities/filter_vars.dart';
import 'package:ops360/app/feature/my_scorecard/domain/entities/scorecard_list_entity.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/scorecard_list_uc.dart';

part 'scorecard_list_event.dart';
part 'scorecard_list_state.dart';

class ScorecardListBloc extends Bloc<ScorecardListEvent, ScorecardListState> {
  final ScorecardListUc scorecardListUc;

  ScorecardListBloc({required this.scorecardListUc}) : super(const ScorecardListState(status: BlocStatus.initial)) {
    on<GetListEvent>((getUserIncentiveList));
  }

  FilterVars filterVars = FilterVars(
    selectedRangeValues: ValueNotifier(const RangeValues(0, 100)),
    selectedSortId: ValueNotifier(0),
    selectedFilterCount: ValueNotifier(0),
  );

  final ValueNotifier<int> selectedYearId = ValueNotifier(0);

  void getUserIncentiveList(
    GetListEvent event,
    Emitter<ScorecardListState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var entity = ScoreCardListEntity(
          yearId: selectedYearId.value,
          minAchieved: filterVars.selectedRangeValues.value.start.toInt(),
          maxAchieved: filterVars.selectedRangeValues.value.end.toInt(),
          sortId: filterVars.selectedSortId.value);

      var response = await scorecardListUc.call(params: UseCaseRequestModel(body: jsonEncode(entity.toJson())));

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
            userIncentiveList: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
