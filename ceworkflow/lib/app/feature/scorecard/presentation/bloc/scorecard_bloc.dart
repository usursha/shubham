
import 'package:ceworkflow/app/feature/guidelines/domain/use_cases/guidelines_load_usecase.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/use_cases/scorecard_load_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:intl/intl.dart';
import 'scorecard_event.dart';
import 'scorecard_state.dart';

class ScoreCardBloc extends Bloc<ScoreCardEvent, ScoreCardState> {
  ScoreCardUseCase scoreCardUseCase;

  ScoreCardBloc({required this.scoreCardUseCase,}) :
  super(const ScoreCardState(),) {
    on<ScoreCardLoadEvent>(scoreCardLoadEvent);
    on<ScoreCardPanelToggleEvent>(scoreCardPanelToggleEvent);
  }

  void scoreCardPanelToggleEvent(ScoreCardPanelToggleEvent event, Emitter<ScoreCardState> emit,) async
  {
    emit(state.copyWith(isScoreCardPanelOpen: event.isPanelOpen),);
  }
  void scoreCardLoadEvent(ScoreCardLoadEvent event, Emitter<ScoreCardState> emit,) async
  {
    try {
        emit(
          state.copyWith(status: BlocStatus.loading),
        );
        var response = await scoreCardUseCase.call(params: UseCaseRequestModel());
        response.fold(
          (fail) => emit(
            state.copyWith(
              status: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            emit(state.copyWith(
              status: BlocStatus.success,
              scoreCardEntity: res,
            ),);
          }
        );

    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }
}