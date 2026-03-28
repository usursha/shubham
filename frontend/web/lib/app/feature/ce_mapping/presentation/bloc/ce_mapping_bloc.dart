import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/atm_list_request_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_list_request_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/submitCeMappingRequestModel.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/use_cases/ce_list_load_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ce_mapping_event.dart';
import 'ce_mapping_state.dart';

class CeMappingBloc extends Bloc<CeMappingEvent, CeMappingState> {
  CeListLoadUseCase ceListLoadUseCase;

  CeMappingBloc({
    required this.ceListLoadUseCase,
  }) : super(
          const CeMappingState(),
        ) {
    on<LoadCEsEvent>(loadCEsEvent);
    on<LoadMappingCEsEvent>(loadMappingCEsEvent);
    on<ATMsLoadEvent>(aTMsLoadEvent);
    on<ExitedCeChangeEvent>(exitedCeChangeEvent);
    on<MappingCeChangeEvent>(mappingCeChangeEvent);
    on<SaveSelectedAtmEvent>(saveSelectedAtmEvent);
    on<SubmitCeMappingEvent>(submitCeMappingEvent);
    on<ClearCeMappingEvent>(clearCeMappingEvent);
    on<ResetATMListEvent>(resetATMListEvent);
  }

  void resetATMListEvent(
      ResetATMListEvent event, Emitter<CeMappingState> emit) {
    try {
      emit(
        state.copyWith(
          selectedAtmList: [],
        ),
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void clearCeMappingEvent(
      ClearCeMappingEvent event, Emitter<CeMappingState> emit) {
    try {
      emit(
        state.copyWith(
            selectedExitedCe: "",
            selectedMappingCe: null,
            mappingCeStatus: BlocStatus.initial,
            atmsStatus: BlocStatus.initial,
            mappingCEListEntity: null,
            atmListEntity: null,
            errorMsg: "",
            selectedAtmList: [],
            isSubmitEnable: false,
            submitCeMappingEntity: null),
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void exitedCeChangeEvent(
      ExitedCeChangeEvent event, Emitter<CeMappingState> emit) {
    try {
      emit(
        state.copyWith(selectedExitedCe: event.ceName),
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void saveSelectedAtmEvent(
      SaveSelectedAtmEvent event, Emitter<CeMappingState> emit) {
    try {
      emit(
        state.copyWith(
            selectedAtmList: event.selectedAtm,
            isSubmitEnable: event.selectedAtm.isNotEmpty ? true : false),
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void mappingCeChangeEvent(
      MappingCeChangeEvent event, Emitter<CeMappingState> emit) {
    try {
      emit(
        state.copyWith(selectedMappingCe: event.ceName),
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void loadCEsEvent(
    LoadCEsEvent event,
    Emitter<CeMappingState> emit,
  ) async {
    try {
      emit(
        state.copyWith(exitedCeStatus: BlocStatus.loading),
      );

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      var response = await ceListLoadUseCase.call(
          params: UseCaseRequestModel(
              body: ceListRequestModelToJson(CeListRequestModel(
        cmUserId: prefs.getString(UserDetails.userName) ?? "",
      ))));
      response.fold(
        (fail) => emit(
          state.copyWith(
            exitedCeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) => emit(
          state.copyWith(
            exitedCeStatus: BlocStatus.success,
            exitedCEListEntity: res,
          ),
        ),
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void loadMappingCEsEvent(
    LoadMappingCEsEvent event,
    Emitter<CeMappingState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
            mappingCeStatus: BlocStatus.loading, selectedMappingCe: ""),
      );

      List<CeListResponseModel> ceList = state.exitedCEListEntity!.ceList
          .where((item) => item.ceUserId != event.ceName)
          .toList();

      emit(
        state.copyWith(
            mappingCeStatus: BlocStatus.success,
            mappingCEListEntity: CeListEntity(ceList: ceList),
            selectedExitedCe: event.ceName),
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void submitCeMappingEvent(
    SubmitCeMappingEvent event,
    Emitter<CeMappingState> emit,
  ) async {
    try {
      emit(
        state.copyWith(submitStatus: BlocStatus.loading),
      );

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      var response = await ceListLoadUseCase.submitMapping(
          params: UseCaseRequestModel(
              body: submitCeMappingRequestModelToJson(
                  SubmitCeMappingRequestModel(
                      activeCeUserId: event.mappingCe,
                      inActiveCeUserId: event.exitedCe,
                      mapAtmId: event.atmList))));
      response.fold(
        (fail) => emit(
          state.copyWith(
            submitStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) => emit(
          state.copyWith(
            submitStatus: BlocStatus.success,
            submitCeMappingEntity: res,
          ),
        ),
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void aTMsLoadEvent(
    ATMsLoadEvent event,
    Emitter<CeMappingState> emit,
  ) async {
    try {
      emit(
        state.copyWith(atmsStatus: BlocStatus.loading),
      );

      var response = await ceListLoadUseCase.loadAtms(
          params: UseCaseRequestModel(
              body: atmListRequestModelToJson(AtmListRequestModel(
        ceUserId: event.ceName ?? "",
      ))));
      response.fold(
        (fail) => emit(
          state.copyWith(
            atmsStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) => emit(
          state.copyWith(
            atmsStatus: BlocStatus.success,
            atmListEntity: res,
          ),
        ),
      );
    } catch (e) {
      state.copyWith(atmsStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }
}
