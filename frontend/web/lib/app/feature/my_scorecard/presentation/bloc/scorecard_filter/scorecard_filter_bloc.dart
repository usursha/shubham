import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/scorecard_filter_items_uc.dart';

part 'scorecard_filter_event.dart';
part 'scorecard_filter_state.dart';

class ScorecardFilterBloc extends Bloc<ScorecardFilterEvent, ScorecardFilterState> {
  final ScorecardFilterItemsUc scorecardFilterItemsUc;

  ScorecardFilterBloc({required this.scorecardFilterItemsUc})
      : super(ScorecardFilterState(
          status: BlocStatus.initial,
          startController: TextEditingController(),
          endController: TextEditingController(),
        )) {
    on<GetFilterItemsEvent>(_getFilterItems);
  }

  void _getFilterItems(
    GetFilterItemsEvent event,
    Emitter<ScorecardFilterState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var response = await scorecardFilterItemsUc.call(params: UseCaseRequestModel());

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
              scoreCardFilter: res,
              rangeValues:
                  RangeValues(res.minMaxValues.minAchieved.toDouble(), res.minMaxValues.maxAchieved.toDouble())));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
