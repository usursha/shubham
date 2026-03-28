import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/data/models/ce_mapping_details_request_model.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/data/models/date_range_request_model.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/data/models/secondary_ce_details_request_model.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/presentation/bloc/manual_assigend_ce_event.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/presentation/bloc/manual_assigned_ce_state.dart';

import '../../../../ce_permanent_mapping/data/models/ce_permanent_mapping_data_request_model.dart';
import '../../../../ce_temp_mapping/data/models/ce_mapping_details_request_model.dart';
import '../../../../ce_temp_mapping/data/models/ce_mapping_details_response.dart';
import '../../data/models/ce_mapping_details_response.dart';
import '../../domain/use_cases/manual_assigned_ce_usecase.dart';

class ManualAssignedCeBloc extends Bloc<ManualAssignedCeEvent, ManualAssignedCeState> {
  CeMappingManualDetailsUseCase ceMappingDetailsDataUseCase;
  SecondaryCeDataUseCase secondaryCeDataUseCase;
  CeTempMappingFilterUc ceTempMappingFilterUc;
  CeTempDetailsUc ceTempDetailsUc;

  ManualAssignedCeBloc(
      {required this.ceMappingDetailsDataUseCase,
        required this.secondaryCeDataUseCase,
        required this.ceTempMappingFilterUc,
        required this.ceTempDetailsUc
      })
      : super(const ManualAssignedCeState()) {
    on<CeMappingDetailsEvent>(ceMappingDetailsEvent);
    on<SecondaryCeDataEvent>(secondaryCeDataEvent);
    on<CeTempDetailsEvent>(ceTempDetailsEvent);
  }


  void ceMappingDetailsEvent(CeMappingDetailsEvent event, Emitter<ManualAssignedCeState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.loading));

      var response = await ceMappingDetailsDataUseCase.call(
          params: UseCaseRequestModel(
              body: ceMappingListRequestModelToJson(CeMappingListRequestModel(
                ceUser: event.userId
              ))));

      response.fold(
            (fail) => emit(
          state.copyWith(
            ceMappingDetailsStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
            (res) {
          debugPrint("month entity success called.");
          emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.success, ceMappingDetailsEntity: res)
            //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
          );
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(ceMappingDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }


  void secondaryCeDataEvent(SecondaryCeDataEvent monthListEvent, Emitter<ManualAssignedCeState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(secondaryCeDataStatus: BlocStatus.loading));

      var response = await secondaryCeDataUseCase.call(
          params: UseCaseRequestModel(
              body: secondaryCeDetailsRequestModelToJson(SecondaryCeDetailsRequestModel(
                   secondaryCeName: ''
              ))));

      response.fold(
            (fail) => emit(
          state.copyWith(
            secondaryCeDataStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
            (res) {
          debugPrint("month entity success called.");
          emit(state.copyWith(secondaryCeDataStatus: BlocStatus.success, secondaryCeDetailsEntity: res)
            //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
          );
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(secondaryCeDataStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void loadCeTempMappingFilterEvent(
      LoadCeTempMappingFilterEvent event,
      Emitter<ManualAssignedCeState> emit,
      ) async {
    try {
      emit.call(state.copyWith(filterCeStatus: BlocStatus.loading));
      var response = await ceTempMappingFilterUc.call(
          params: UseCaseRequestModel(body: cePermanentMappingDataRequestModelToJson(CePermanentMappingDataRequestModel(ceId: event.userId))));

      response.fold(
            (fail) => emit.call(
          state.copyWith(
            filterCeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
            (res) {
          emit.call(state.copyWith(
              filterCeStatus: BlocStatus.success,
              ceTempMappingFilterEntity: res,
              bankList: res.bankList,
              cityList: res.cityList,
              tempBankList: res.bankList,
              tempCityList: res.cityList));
          add( FilterTableDataEvent(pageNumber: 1));
        },
      );
    } catch (e) {
      state.copyWith(filterCeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }


  void ceTempDetailsEvent(CeTempDetailsEvent event, Emitter<ManualAssignedCeState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(ceTempDetailsStatus: BlocStatus.loading));

      var response = await ceTempDetailsUc.call(
          params: UseCaseRequestModel(body: ceTempMappingDetailsRequestModelToJson(CeTempMappingDetailsRequestModel(excludeCEUsername: event.userId))));

      response.fold(
            (fail) => emit(
          state.copyWith(
            ceTempDetailsStatus: BlocStatus.error,
            errorMsg: fail.message
          ),
        ),
            (res) {
              debugPrint("temp list response : ${res.ceDetailsResponse[0].totalAtms}");

          emit(state.copyWith( ceTempDetailsEntity: res,ceTempDetailsStatus: BlocStatus.success)
            //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
          );
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(ceTempDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }


  void ceTempMappingSelectAtmForMappingEvent(
      CeTempMappingSelectAtmForMappingEvent event,
      Emitter<ManualAssignedCeState> emit,
      ) async {
    try {
      emit.call(state.copyWith(selectedMappingAtm: event.atmId));
      //add(LoadSecondaryCeListEvent(userId: event.userId, atmId: event.atmId));
    } catch (e) {
      state.copyWith(ceMappingDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }


}
