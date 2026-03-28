import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:meta/meta.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/active_leaves_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/reset_mapping_reasons_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/extend_mapping_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/get_reset_mapping_resons_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/reset_mapping_usecase.dart';

part 'reset_mapping_event.dart';
part 'reset_mapping_state.dart';

class ResetMappingBloc extends Bloc<ResetMappingEvent, ResetMappingState> {
  final ResetMappingUsecase resetMappingUsecase;
  final ExtendMappingUsecase extendMappingUsecase;
  final GetResetMappingResonsUsecase resetMappingResonsUsecase;

  ResetMappingBloc({
    required this.resetMappingUsecase,
    required this.extendMappingUsecase,
    required this.resetMappingResonsUsecase,
  }) : super(ResetMappingState()) {
    on<ResetMapping>(_onResetMapping);
    on<GetReasonsForResetMapping>(_onGetReasonsForResetMapping);
    on<ExtendMapping>(_onExtendmapping);
    on<SetSelectedCE>(_onSetSelectedCE);
    on<SetSelectedReason>(_onSetSelectedReason);
  }

  FutureOr<void> _onResetMapping(ResetMapping event, Emitter<ResetMappingState> emit) async {
    try {
      emit.call(state.copyWith(resetMappingStatus: BlocStatus.loading));

      var response = await resetMappingUsecase.call(params: UseCaseRequestModel<String>(body: ''));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            resetMappingStatus: BlocStatus.error,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            resetMappingStatus: BlocStatus.success,
          ));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(
        resetMappingStatus: BlocStatus.error,
      );
    }
  }

  FutureOr<void> _onGetReasonsForResetMapping(GetReasonsForResetMapping event, Emitter<ResetMappingState> emit) async {
    try {
      emit.call(state.copyWith(reasonsStatus: BlocStatus.loading));

      var response = await resetMappingResonsUsecase.call(params: UseCaseRequestModel<String>(body: ''));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            reasonsStatus: BlocStatus.error,
            resetMappingReasonsEntity: null,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            reasonsStatus: BlocStatus.success,
            resetMappingReasonsEntity: res,
          ));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(
        reasonsStatus: BlocStatus.error,
        resetMappingReasonsEntity: null,
      );
    }
  }

  FutureOr<void> _onExtendmapping(ExtendMapping event, Emitter<ResetMappingState> emit) async {
    try {
      emit.call(state.copyWith(extendMappingStatus: BlocStatus.loading));

      var response = await extendMappingUsecase.call(params: UseCaseRequestModel<String>(body: ''));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            extendMappingStatus: BlocStatus.error,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            extendMappingStatus: BlocStatus.success,
          ));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(
        extendMappingStatus: BlocStatus.error,
      );
    }
  }

  FutureOr<void> _onSetSelectedCE(SetSelectedCE event, Emitter<ResetMappingState> emit) {
    emit(state.copyWith(
      selectedCEs: event.selectedCes,
    ));
  }

  FutureOr<void> _onSetSelectedReason(SetSelectedReason event, Emitter<ResetMappingState> emit) {
    emit(state.copyWith(
      selectedReason: event.reason,
    ));
  }
}
