import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_group_by_ce.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_secondary_ce_request_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/modify_ce_mapping_data_response_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/modify_ce_mapping_request_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_data_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_secondary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/modify_ce_mapping_data_usecase.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/modify_ce_mapping_primary_ce_uc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/usecases/modify_ce_mapping_secondary_ce_uc.dart';

import '../../../../../core/models/mapping_preview_model.dart';

part 'modify_ce_mapping_event.dart';
part 'modify_ce_mapping_state.dart';

class ModifyCeMappingBloc extends Bloc<ModifyCeMappingEvent, ModifyCeMappingState> {
  final ModifyCeMappingDataUseCase modifyCeMappingDataUseCase;
  final ModifyCeMappingPrimaryCeUc modifyCeMappingPrimaryCeUc;
  final ModifyCeMappingSecondaryCeUc modifyCeMappingSecondaryCeUc;

  ModifyCeMappingBloc(
      {required this.modifyCeMappingDataUseCase, required this.modifyCeMappingSecondaryCeUc, required this.modifyCeMappingPrimaryCeUc})
      : super(const ModifyCeMappingState(status: BlocStatus.initial)) {
    on<LoadModifyCeMappingDataEvent>((loadExitedCeMappingListEvent));
    on<ModifyCeMappingSelectAtmForMappingEvent>((modifyCeMappingSelectAtmForMappingEvent));
    on<ModifyCeMappingLoadSecondaryCeListEvent>((modifyCeMappingLoadSecondaryCeListEvent));
    on<ModifyCeMappingAssignCeToATMEvent>((modifyCeMappingAssignCeToATMEvent));
    on<ModifyFilterTableDataEvent>((modifyFilterTableDataEvent));
    on<ModifyCeMappingFilterApplyEvent>((modifyCeMappingFilterApplyEvent));
    on<LoadModifyCeMappingPrimaryCeDetailsEvent>((loadModifyCeMappingPrimaryCeDetailsEvent));
  }
  final ValueNotifier<String?> selectedDropdownCe = ValueNotifier(null);
  final ValueNotifier<TextEditingController?> searchController = ValueNotifier(TextEditingController());

  void loadModifyCeMappingPrimaryCeDetailsEvent(
    LoadModifyCeMappingPrimaryCeDetailsEvent event,
    Emitter<ModifyCeMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(primaryCeStatus: BlocStatus.loading));
      var response = await modifyCeMappingPrimaryCeUc.call(params: UseCaseRequestModel(body: event.userId));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            primaryCeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(primaryCeStatus: BlocStatus.success, modifyCeMappingPrimaryCeEntity: res, primaryCeUserId: event.userId));
        },
      );
    } catch (e) {
      state.copyWith(primaryCeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void modifyCeMappingFilterApplyEvent(
    ModifyCeMappingFilterApplyEvent event,
    Emitter<ModifyCeMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));
      List<ModifyCeMappingDataResponseModel> oldList = state.modifyCeMappingDataEntity!.data;
      List<ModifyCeMappingDataResponseModel> searchFilterList = [];
      List<ModifyCeMappingDataResponseModel> selectedCeList = [];
      List<ModifyCeMappingDataResponseModel> newFilterList = [];
      List<ModifyCeMappingDataResponseModel> result = [];
      List<CePermanentMappingFilterBank> oldBankList = state.tempBankList;
      List<CePermanentMappingFilterCity> oldCityList = state.tempCityList;
      // Get only selected bank names
      final selectedBanks = oldBankList.where((f) => f.isSelected).map((f) => f.bankName).toSet();
      final selectedCities = oldCityList.where((f) => f.isSelected).map((f) => f.cityName).toSet();

      if (selectedBanks.isEmpty && selectedCities.isEmpty && event.searchTerm.isEmpty && selectedDropdownCe.value == null) {
        newFilterList = oldList;
      } else {
        if (selectedBanks.isNotEmpty || selectedCities.isNotEmpty) {
          newFilterList = oldList.where((r) {
            final bankMatch = selectedBanks.contains(r.bankName);
            final cityMatch = selectedCities.contains(r.city);
            return bankMatch || cityMatch; // OR condition
          }).toList();
        }
        if (event.searchTerm.isNotEmpty) {
          searchFilterList = oldList.where((r) {
            final bankMatch = r.bankName.toLowerCase().contains(event.searchTerm.toLowerCase());
            final atmMatch = r.atmCode.toLowerCase().contains(event.searchTerm.toLowerCase());
            return bankMatch || atmMatch; // OR condition
          }).toList();
        }
        if (selectedDropdownCe.value != null) {
          selectedCeList = oldList.where((r) => r.tempCeId == selectedDropdownCe.value).toList();
        }
      }
      result = [...newFilterList, ...searchFilterList, ...selectedCeList];
      emit.call(state.copyWith(
          status: BlocStatus.success,
          filterRecords: result,
          pageNumber: 1,
          filterRecordsCount: result.length,
          bankList: state.tempBankList,
          cityList: state.tempCityList));
      add(const ModifyFilterTableDataEvent(pageNumber: 1));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void modifyCeMappingAssignCeToATMEvent(
    ModifyCeMappingAssignCeToATMEvent event,
    Emitter<ModifyCeMappingState> emit,
  ) async {
    try {
      if (state.selectedMappingAtm.isNotEmpty) {
        emit.call(state.copyWith(status: BlocStatus.loading, secondaryCeStatus: BlocStatus.loading));
        ModifyCeMappingDataEntity? modifyCeMappingDataEntity = state.modifyCeMappingDataEntity;
        int index = modifyCeMappingDataEntity!.data.indexWhere((p) => p.atmCode == state.selectedMappingAtm);

        if (index != -1) {
          modifyCeMappingDataEntity.data[index].distFromBase =
              event.disc.isEmpty ? "" : double.parse(double.parse(event.disc).toStringAsFixed(1)).toString();
          modifyCeMappingDataEntity.data[index].tempCeId = event.userId;
          modifyCeMappingDataEntity.data[index].status = "1";
          modifyCeMappingDataEntity.data[index].ceId = event.mappedCeId;
        }
        add(ModifyFilterTableDataEvent(pageNumber: state.pageNumber));
        ModifyCeMappingPrimaryCeEntity? cePermanentMappingPrimaryCeEntity = state.modifyCeMappingPrimaryCeEntity;
        cePermanentMappingPrimaryCeEntity!.primaryCe.mappedAtm = cePermanentMappingPrimaryCeEntity.primaryCe.mappedAtm + 1;
        cePermanentMappingPrimaryCeEntity.primaryCe.mappedAtmPercentage =
            (((cePermanentMappingPrimaryCeEntity.primaryCe.mappedAtm + 1) / cePermanentMappingPrimaryCeEntity.primaryCe.assignedAtm) * 100)
                .toStringAsFixed(2);
        emit.call(state.copyWith(
          modifyCeMappingDataEntity: modifyCeMappingDataEntity,
          status: BlocStatus.success,
          modifyCeMappingPrimaryCeEntity: cePermanentMappingPrimaryCeEntity,
          secondaryCeStatus: BlocStatus.success,
        ));
        add(const ModifyCeMappingGroupByCeEvent());
      }
    } catch (e) {
      print("Catch ${e}");
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void modifyFilterTableDataEvent(
    ModifyFilterTableDataEvent event,
    Emitter<ModifyCeMappingState> emit,
  ) async {
    try {
      int startIndex = (event.pageNumber - 1) * state.perPageRecords;
      int endIndex = startIndex + state.perPageRecords;
      if (startIndex >= state.filterRecords.length) {
        emit.call(state.copyWith(displayRecords: [], filterRecordsCount: 0));
      } else {
        if (endIndex > state.filterRecords.length) {
          endIndex = state.filterRecords.length; // adjust if out of range
        }
        emit.call(state.copyWith(
          displayRecords: state.filterRecords.sublist(startIndex, endIndex),
          pageNumber: event.pageNumber,
        ));
      }
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void modifyCeMappingLoadSecondaryCeListEvent(
    ModifyCeMappingLoadSecondaryCeListEvent event,
    Emitter<ModifyCeMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(secondaryCeStatus: BlocStatus.loading));
      var response = await modifyCeMappingSecondaryCeUc.call(
          params: UseCaseRequestModel(
              body: cePermanentMappingSecondaryCeRequestModelToJson(
                  CePermanentMappingSecondaryCeRequestModel(primaryCeName: event.userId, atmId: event.atmId))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            secondaryCeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            secondaryCeStatus: BlocStatus.success,
            modifyCeMappingSecondaryCeEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(secondaryCeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void modifyCeMappingSelectAtmForMappingEvent(
    ModifyCeMappingSelectAtmForMappingEvent event,
    Emitter<ModifyCeMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(selectedMappingAtm: event.atmId));
      add(ModifyCeMappingLoadSecondaryCeListEvent(userId: event.userId, atmId: event.atmId));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadExitedCeMappingListEvent(
    LoadModifyCeMappingDataEvent event,
    Emitter<ModifyCeMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(tableDataStatus: BlocStatus.loading));
      var response = await modifyCeMappingDataUseCase.call(
          params: UseCaseRequestModel(body: modifyCeMappingDataRequestModelToJson(ModifyCeMappingDataRequestModel(ceUserId: event.userId))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            tableDataStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          final uniqueAtms = res.data.map((r) => r.atmCode).toSet().toList();
          final uniqueBanks = res.data.map((r) => r.bankName).toSet().toList();

          final result = [...uniqueAtms, ...uniqueBanks];
          emit.call(state.copyWith(
              status: BlocStatus.success,
              filterRecordsCount: res.data.length,
              pageNumber: 1,
              searchList: result,
              modifyCeMappingDataEntity: res,
              filterRecords: res.data));
          add(const ModifyFilterTableDataEvent(pageNumber: 1));

          add(const ModifyCeMappingGroupByCeEvent());
        },
      );
    } catch (e) {
      state.copyWith(tableDataStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
