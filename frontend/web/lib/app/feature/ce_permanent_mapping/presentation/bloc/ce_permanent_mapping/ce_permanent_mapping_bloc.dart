import 'package:auto_route/auto_route.dart';
import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/feature/show_dialog_wrapper/dialog_wrapper.dart';
import 'package:ops360/app/core/models/mapping_preview_model.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_data_request_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_data_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_exited_list_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_group_by_ce.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_secondary_ce_request_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_submit_request_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_data_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_exited_list_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_filter_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_secondary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_submit_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_data_ce_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_exited_list_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_filter_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_primary_ce_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_secondary_ce_uc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/use_cases/ce_permanent_mapping_submit_uc.dart';

part 'ce_permanent_mapping_event.dart';
part 'ce_permanent_mapping_state.dart';

class CePermanentMappingBloc extends Bloc<CePermanentMappingEvent, CePermanentMappingState> {
  final CePermanentMappingExitedListUc cePermanentMappingExitedListUc;
  final CePermanentMappingPrimaryCeUc cePermanentMappingPrimaryCeUc;
  final CePermanentMappingSecondaryCeUc cePermanentMappingSecondaryCeUc;
  final CePermanentMappingDataUc cePermanentMappingDataUc;
  final CePermanentMappingFilterUc cePermanentMappingFilterUc;
  final CePermanentMappingSubmitUc cePermanentMappingSubmitUc;

  CePermanentMappingBloc(
      {required this.cePermanentMappingExitedListUc,
      required this.cePermanentMappingPrimaryCeUc,
      required this.cePermanentMappingSecondaryCeUc,
      required this.cePermanentMappingFilterUc,
      required this.cePermanentMappingSubmitUc,
      required this.cePermanentMappingDataUc})
      : super(const CePermanentMappingState(status: BlocStatus.initial)) {
    on<LoadExitedCeMappingListEvent>((loadExitedCeMappingListEvent));
    on<LoadPrimaryCeDetailsEvent>((loadPrimaryCeDetailsEvent));
    on<LoadSecondaryCeListEvent>((loadSecondaryCeListEvent));
    on<LoadCePermanentMappingDataEvent>((loadCePermanentMappingDataEvent));
    on<FilterTableDataEvent>((filterTableDataEvent));
    on<LoadCePermanentMappingFilterEvent>((loadCePermanentMappingFilterEvent));
    on<FilterBankClickEvent>((filterBankClickEvent));
    on<FilterCityClickEvent>((filterCityClickEvent));
    on<CePermanentMappingFilterTabEvent>((cePermanentMappingFilterTabEvent));
    on<CePermanentMappingFilterApplyEvent>((cePermanentMappingFilterApplyEvent));
    on<CePermanentMappingFilterClearEvent>((cePermanentMappingFilterClearEvent));
    on<CePermanentMappingFilterDefaultValueEvent>((cePermanentMappingFilterDefaultValueEvent));
    on<CePermanentMappingSelectAtmForMappingEvent>((cePermanentMappingSelectAtmForMappingEvent));
    on<CePermanentMappingAssignCeToATMEvent>((cePermanentMappingAssignCeToATMEvent));
    on<CePermanentMappingPreviewEvent>((cePermanentMappingPreviewEvent));
    on<CePermanentMappingSubmitEvent>((cePermanentMappingSubmitEvent));
    on<CePermanentMappingGroupByCeEvent>((cePermanentMappingGroupByCeEvent));
    on<CePermanentMappingResetEvent>((cePermanentMappingResetEvent));
  }
  final ValueNotifier<String?> selectedDropdownCe = ValueNotifier(null);
  final ValueNotifier<TextEditingController?> searchController = ValueNotifier(TextEditingController());

  void cePermanentMappingResetEvent(
    CePermanentMappingResetEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      selectedDropdownCe.value = null;
      searchController.value!.text = "";
      add(LoadCePermanentMappingDataEvent(userId: event.userId));
      add(LoadSecondaryCeListEvent(userId: event.userId, atmId: ""));
      add(LoadCePermanentMappingFilterEvent(userId: event.userId));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void cePermanentMappingGroupByCeEvent(
    CePermanentMappingGroupByCeEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      List<CePermanentMappingDataResponseModel> tableList =
          state.cePermanentMappingDataEntity!.data.where((item) => item.assignedCe.isNotEmpty).toList();

      var grouped = groupBy(tableList, (name) => name.assignedCe).map((key, value) => MapEntry(key, value.length));
      grouped.forEach((key, value) {
        print("$key => $value");
      });
      List<GroupByCeModel> modelList = grouped.entries.map((entry) => GroupByCeModel.fromMap(entry)).toList();
      emit.call(state.copyWith(groupByCes: modelList));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void cePermanentMappingSubmitEvent(
    CePermanentMappingSubmitEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(mappingSubmitStatus: BlocStatus.loading));
      List<MappingList> mappingList = [];
      for (var item in state.cePermanentMappingDataEntity!.data.where((item) => item.assignedCe.isNotEmpty)) {
        int mappingIndex = mappingList.indexWhere((p) => p.ceName == item.assignedCe);
        if (mappingIndex != -1) {
          if (mappingList[mappingIndex].atms.isNotEmpty) {
            mappingList[mappingIndex].atms = "${mappingList[mappingIndex].atms},${item.atmId}";
          } else {
            mappingList[mappingIndex].atms = state.selectedMappingAtm;
          }
        } else {
          mappingList.add(MappingList(
              primaryCeId: int.parse(state.cePermanentMappingPrimaryCeEntity!.primaryCe.ceId),
              mappedCeId: int.parse(item.ceId),
              ceName: item.assignedCe,
              atms: item.atmId));
        }
      }
      CePermanentMappingSubmitMappingRequestModel model = CePermanentMappingSubmitMappingRequestModel(
          leaveId: int.parse(state.cePermanentMappingPrimaryCeEntity!.primaryCe.leaveId), mappedType: "Permanent", mappingList: mappingList);
      var response =
          await cePermanentMappingSubmitUc.call(params: UseCaseRequestModel(body: cePermanentMappingSubmitMappingRequestModelToJson(model)));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            mappingSubmitStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          Navigator.pop(event.popupContext);
          String ceName = state.cePermanentMappingPrimaryCeEntity!.primaryCe.ceFullName;
          String assignedCeNames = state.cePermanentMappingDataEntity!.data.map((item) => item.assignedCe).toSet().join(", ");
          int assignedAtms = state.cePermanentMappingDataEntity!.data.where((item) => item.assignedCe.isNotEmpty).length;
          emit.call(state.copyWith(mappingSubmitStatus: BlocStatus.success, cePermanentMappingSubmitEntity: res));
          DialogWrapper.display(
            context: event.context,
            height: null,
            isDismissible: false,
            title: "Mapping Successful!",
            subTitle: "$ceName’s’ $assignedAtms ATMs has been successfully mapped to $assignedCeNames",
            messageType: MessageType.success,
            hideCancelButton: true,
            onSubmitClick: () {
              event.context.router.push(const CePermanentMappingPageRoute());
            },
            onCloseClick: () {
              event.context.router.push(const CePermanentMappingPageRoute());
            },
            onCancelClick: () {
              event.context.router.push(const CePermanentMappingPageRoute());
            },
          );
        },
      );
    } catch (e) {
      print("Mapping Preview Catch $e");
      state.copyWith(mappingSubmitStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void cePermanentMappingPreviewEvent(
    CePermanentMappingPreviewEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(mappingPreviewStatus: BlocStatus.loading));
      List<CeAtmMappedList> mappingList = [];
      for (var item in state.cePermanentMappingDataEntity!.data.where((item) => item.assignedCe.isNotEmpty)) {
        int mappingIndex = mappingList.indexWhere((p) => p.ceName == item.assignedCe);
        if (mappingIndex != -1) {
          if (mappingList[mappingIndex].atms.isNotEmpty) {
            mappingList[mappingIndex].atms = "${mappingList[mappingIndex].atms},${item.atmId}";
          } else {
            mappingList[mappingIndex].atms = state.selectedMappingAtm;
          }
        } else {
          mappingList.add(CeAtmMappedList(mappedAtmCount: item.atmId.split(",").length, ceName: item.assignedCe, atms: item.atmId));
        }
      }
      CeMappingPreviewModel model = CeMappingPreviewModel(
          totalAtm: state.cePermanentMappingPrimaryCeEntity!.primaryCe.assignedAtm,
          mappedAtm: state.cePermanentMappingPrimaryCeEntity!.primaryCe.mappedAtm,
          ceAtmMappedList: mappingList);
      emit.call(state.copyWith(ceMappingPreviewModel: model, mappingPreviewStatus: BlocStatus.success));
    } catch (e) {
      print("Mapping Preview Catch $e");
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void cePermanentMappingAssignCeToATMEvent(
    CePermanentMappingAssignCeToATMEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      if (state.selectedMappingAtm.isNotEmpty) {
        emit.call(state.copyWith(status: BlocStatus.loading, secondaryCeStatus: BlocStatus.loading));
        CePermanentMappingDataEntity? cePermanentMappingDataEntity = state.cePermanentMappingDataEntity;
        int index = cePermanentMappingDataEntity!.data.indexWhere((p) => p.atmId == state.selectedMappingAtm);

        if (index != -1) {
          cePermanentMappingDataEntity.data[index].distFromBase =
              event.disc.isEmpty ? "" : double.parse(double.parse(event.disc).toStringAsFixed(1)).toString();
          cePermanentMappingDataEntity.data[index].assignedCe = event.userId;
          cePermanentMappingDataEntity.data[index].status = "1";
          cePermanentMappingDataEntity.data[index].ceId = event.mappedCeId;
        }
        add(FilterTableDataEvent(pageNumber: state.pageNumber));
        // int ceMappedAtmCount = cePermanentMappingDataEntity.data.where((p) => p.assignedCe.isNotEmpty).toList().length;
        CePermanentMappingPrimaryCeEntity? cePermanentMappingPrimaryCeEntity = state.cePermanentMappingPrimaryCeEntity;
        cePermanentMappingPrimaryCeEntity!.primaryCe.mappedAtm = cePermanentMappingPrimaryCeEntity!.primaryCe.mappedAtm + 1;
        cePermanentMappingPrimaryCeEntity.primaryCe.mappedAtmPercentage =
            (((cePermanentMappingPrimaryCeEntity!.primaryCe.mappedAtm + 1) / cePermanentMappingPrimaryCeEntity.primaryCe.assignedAtm) * 100)
                .toStringAsFixed(2);
        emit.call(state.copyWith(
          cePermanentMappingDataEntity: cePermanentMappingDataEntity,
          status: BlocStatus.success,
          cePermanentMappingPrimaryCeEntity: cePermanentMappingPrimaryCeEntity,
          secondaryCeStatus: BlocStatus.success,
        ));
        add(const CePermanentMappingGroupByCeEvent());
      }
    } catch (e) {
      print("Catch ${e}");
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void cePermanentMappingSelectAtmForMappingEvent(
    CePermanentMappingSelectAtmForMappingEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(selectedMappingAtm: event.atmId));
      add(LoadSecondaryCeListEvent(userId: event.userId, atmId: event.atmId));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void cePermanentMappingFilterApplyEvent(
    CePermanentMappingFilterApplyEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));
      List<CePermanentMappingDataResponseModel> oldList = state.cePermanentMappingDataEntity!.data;
      List<CePermanentMappingDataResponseModel> searchFilterList = [];
      List<CePermanentMappingDataResponseModel> selectedCeList = [];
      List<CePermanentMappingDataResponseModel> newFilterList = [];
      List<CePermanentMappingDataResponseModel> result = [];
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
            final atmMatch = r.atmId.toLowerCase().contains(event.searchTerm.toLowerCase());
            return bankMatch || atmMatch; // OR condition
          }).toList();
        }
        if (selectedDropdownCe.value != null) {
          selectedCeList = oldList.where((r) => r.assignedCe == selectedDropdownCe.value).toList();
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
      add(const FilterTableDataEvent(pageNumber: 1));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void filterTableDataEvent(
    FilterTableDataEvent event,
    Emitter<CePermanentMappingState> emit,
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

  void cePermanentMappingFilterTabEvent(
    CePermanentMappingFilterTabEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(selectedFilterTab: event.selectedTab));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void cePermanentMappingFilterClearEvent(
    CePermanentMappingFilterClearEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      final resetBankList = state.bankList
          .map((b) => CePermanentMappingFilterBank(
                bankName: b.bankName,
                isSelected: false,
                count: b.count,
              ))
          .toList();

      final resetCityList = state.cityList
          .map((c) => CePermanentMappingFilterCity(
                cityName: c.cityName,
                isSelected: false,
                count: c.count,
              ))
          .toList();
      emit.call(state.copyWith(tempBankList: resetBankList, tempCityList: resetCityList, selectedFilterTab: 0));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void cePermanentMappingFilterDefaultValueEvent(
    CePermanentMappingFilterDefaultValueEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(tempBankList: state.bankList, tempCityList: state.cityList, selectedFilterTab: 0));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void filterBankClickEvent(
    FilterBankClickEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      final oldList = state.tempBankList;
      final newList = List<CePermanentMappingFilterBank>.from(oldList);
      final index = newList.indexWhere((p) => p.bankName == event.model.bankName);
      if (index != -1) {
        newList[index] = event.model;
      }
      emit(state.copyWith(
        tempBankList: newList,
      ));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void filterCityClickEvent(
    FilterCityClickEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      final oldList = state.tempCityList;
      final newList = List<CePermanentMappingFilterCity>.from(oldList);
      final index = newList.indexWhere((p) => p.cityName == event.model.cityName);
      if (index != -1) {
        newList[index] = event.model;
      }
      emit(state.copyWith(
        tempCityList: newList,
      ));
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadCePermanentMappingFilterEvent(
    LoadCePermanentMappingFilterEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(filterCeStatus: BlocStatus.loading));
      var response = await cePermanentMappingFilterUc.call(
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
              cePermanentMappingFilterEntity: res,
              bankList: res.bankList,
              cityList: res.cityList,
              tempBankList: res.bankList,
              tempCityList: res.cityList));
          add(const FilterTableDataEvent(pageNumber: 1));
        },
      );
    } catch (e) {
      state.copyWith(filterCeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadCePermanentMappingDataEvent(
    LoadCePermanentMappingDataEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));
      var response = await cePermanentMappingDataUc.call(
          params: UseCaseRequestModel(body: cePermanentMappingDataRequestModelToJson(CePermanentMappingDataRequestModel(ceId: event.userId))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          final uniqueAtms = res.data.map((r) => r.atmId).toSet().toList();
          final uniqueBanks = res.data.map((r) => r.bankName).toSet().toList();

          final result = [...uniqueAtms, ...uniqueBanks];
          emit.call(state.copyWith(
              status: BlocStatus.success,
              filterRecordsCount: res.data.length,
              pageNumber: 1,
              searchList: result,
              cePermanentMappingDataEntity: res,
              filterRecords: res.data));
          add(const FilterTableDataEvent(pageNumber: 1));

          add(const CePermanentMappingGroupByCeEvent());
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadPrimaryCeDetailsEvent(
    LoadPrimaryCeDetailsEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(primaryCeStatus: BlocStatus.loading));
      var response = await cePermanentMappingPrimaryCeUc.call(params: UseCaseRequestModel(body: event.userId));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            primaryCeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(primaryCeStatus: BlocStatus.success, cePermanentMappingPrimaryCeEntity: res, primaryCeUserId: event.userId));
        },
      );
    } catch (e) {
      state.copyWith(primaryCeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadSecondaryCeListEvent(
    LoadSecondaryCeListEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(secondaryCeStatus: BlocStatus.loading));
      var response = await cePermanentMappingSecondaryCeUc.call(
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
            cePermanentMappingSecondaryCeEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(secondaryCeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadExitedCeMappingListEvent(
    LoadExitedCeMappingListEvent event,
    Emitter<CePermanentMappingState> emit,
  ) async {
    try {
      emit.call(state.copyWith(exitedCeStatus: BlocStatus.loading));
      var response = await cePermanentMappingExitedListUc.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            exitedCeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            exitedCeStatus: BlocStatus.success,
            cePermanentMappingExitedListEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(exitedCeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
