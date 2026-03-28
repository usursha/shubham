
import 'package:ceworkflow/app/feature/guidelines/domain/use_cases/guidelines_load_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:intl/intl.dart';
import 'guidelines_event.dart';
import 'guidelines_state.dart';

class GuidelinesBloc extends Bloc<GuidelinesEvent, GuidelinesState> {
  GuidelinesUseCase guidelinesUseCase;

  GuidelinesBloc({required this.guidelinesUseCase,}) :
  super(const GuidelinesState(),) {
    on<GuidelinesLoadEvent>(guidelinesLoadEvent);
  }

  void guidelinesLoadEvent(GuidelinesLoadEvent event, Emitter<GuidelinesState> emit,) async
  {
    try {
        emit(
          state.copyWith(status: BlocStatus.loading),
        );
        var response = await guidelinesUseCase.call(params: UseCaseRequestModel());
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
              guidelinesEntity: res,
            ),);
          }
        );

    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }
}