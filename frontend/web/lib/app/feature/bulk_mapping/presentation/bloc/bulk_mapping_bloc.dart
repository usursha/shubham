import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/models/mapping_preview_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bm_filter_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bm_filter_vars.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bulk_ce_user_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/exited_ce_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/un_mapped_atm_model.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/entities/assign_atm_entity.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/entities/bulk_ce_user_details_entity.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/entities/un_mapped_atm_distance_entity.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_all_ce_user_list_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_assign_atms_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_exited_ce_details_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_filter_data_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_get_atms_distance_uc.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/use_cases/bm_get_unmapped_atms_uc.dart';

part 'bulk_mapping_event.dart';
part 'bulk_mapping_state.dart';

class BulkMappingBloc extends Bloc<BulkMappingEvent, BulkMappingState> {
  final BMExitedCeDetailsListUc bmExitedCeDetailsListUc;
  final BMAllCeUserListUc bmAllCeUserListUc;
  final BMGetUnMappedAtmsUc bmGetUnMappedAtmsUc;
  final BMGetAtmsDistanceUc bmGetAtmsDistanceUc;
  final BMAssignAtmsUc bmAssignAtmsUc;
  final BMFilterDataUc bmFilterDataUc;
  BulkMappingBloc({
    required this.bmExitedCeDetailsListUc,
    required this.bmAllCeUserListUc,
    required this.bmGetUnMappedAtmsUc,
    required this.bmGetAtmsDistanceUc,
    required this.bmAssignAtmsUc,
    required this.bmFilterDataUc,
  }) : super(BulkMappingState(
            status: BlocStatus.initial,
            filterVars: BMFilterVars(
              selectedBanks: [],
              selectedCity: [],
            ))) {
    on<BMGetExitedCeListEvent>(getExitedCeDetailsList);
    // on<BMSelectFilterEvent>(selectFilter);
    on<BMGetAllCeUsersEvent>(getAllCeUsers);
    on<BMGetUnMappedAtmsEvent>(getUnMappedAtmsInitial);
    on<BMGetAtmsDistanceEvent>(getAtmListWithDistance);
    on<BMAssignAtmsEvent>(bulkAssignAtms);
    on<BMSelectCeEvent>(onSelectCe);
    on<BMAddAtmIntoCurrentCeEvent>(addAtmIntoCurrentCe);
    on<BMGetFilterDataEvent>(getFilterData);
    on<BMSetPreviewCeMappingEvent>(setPreviewCeMapping);
    on<BMSearchAndFilterAtmsEvent>(searchAndFilterList);
  }

  void searchAndFilterList(
    BMSearchAndFilterAtmsEvent event,
    Emitter<BulkMappingState> emit,
  ) async {
    try {
      log("onSearchChanged called - ${event.search}");
      emit.call(state.copyWith(unMappedAtmListStatus: BlocStatus.loading));

      var search = event.search ?? state.search;
      var filterVars = event.selectedFilterVars ?? state.filterVars;

      var filteredList = state.unMappedAtmList.where((e) => e.atmCode.toLowerCase().contains(search.toLowerCase())).toList();

      print("filter Selected citys ${filterVars.selectedCity}");
      if (filterVars.selectedCity.isNotEmpty) {
        filteredList = filteredList.where((e) => filterVars.selectedCity.contains(e.city)).toList();
      }
      print(filteredList.map((e) => e.toJson()).toList());

      if (filterVars.selectedBanks.isNotEmpty) {
        filteredList = filteredList.where((e) => filterVars.selectedBanks.contains(e.bankName)).toList();
      }

      emit.call(state.copyWith(
        unMappedAtmListStatus: BlocStatus.success,
        filteredUnMappedAtmList: filteredList,
        search: search,
        filterVars: filterVars,
      ));
    } catch (e) {
      state.copyWith(unMappedAtmListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void setPreviewCeMapping(
    BMSetPreviewCeMappingEvent event,
    Emitter<BulkMappingState> emit,
  ) {
    print("setPreviewCeMapping called");
    emit.call(state.copyWith(ceMappingPreviewStatus: BlocStatus.loading));

    List<CeAtmMappedList> list = [];
    state.bulkUserList.map(
      (e) {
        if (e.atmList!.value.isNotEmpty) {
          var ceObject = CeAtmMappedList(
              mappedAtmCount: e.atmList!.value.length,
              ceName: e.fullName,
              ceId: e.userId,
              atms: e.atmList!.value
                  .map(
                    (e) => e.atmCode,
                  )
                  .toList()
                  .join(', '));
          list.add(ceObject);
        }
      },
    ).toList();

    var previewModel =
        CeMappingPreviewModel(totalAtm: state.exitedCeDetailsModel!.totalAtms, mappedAtm: state.totalMappedAtmCount, ceAtmMappedList: list);

    print("Preview Model ${previewModel.toJson()}");
    emit.call(state.copyWith(ceMappingPreviewModel: previewModel, ceMappingPreviewStatus: BlocStatus.success));
  }

  void getFilterData(
    BMGetFilterDataEvent event,
    Emitter<BulkMappingState> emit,
  ) async {
    try {
      print("getFilterData called");
      emit.call(state.copyWith(bmFilterModelStatus: BlocStatus.loading));

      var entity = BulkCeUserDetailsEntity(
        excludeCeUsername: event.userName,
      );

      var response = await bmFilterDataUc.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            bmFilterModelStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            bmFilterModelStatus: BlocStatus.success,
            bmFilterModel: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(bmFilterModelStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void addAtmIntoCurrentCe(
    BMAddAtmIntoCurrentCeEvent event,
    Emitter<BulkMappingState> emit,
  ) async {
    try {
      print("addAtmIntoCurrentCe called");
      // emit.call(state.copyWith(unMappedAtmListStatus: BlocStatus.loading));

      List<UnMappedAtmModel> updatedAtmList = List.from(state.selectedCe!.atmList!.value);

      if (updatedAtmList.contains(event.atmModel)) {
        updatedAtmList.removeWhere((atm) => atm.atmCode == event.atmModel.atmCode);
      } else {
        updatedAtmList.add(event.atmModel);
      }

      emit.call(state.copyWith(
        // unMappedAtmListStatus: BlocStatus.success,
        bulkUserList: state.bulkUserList,
      ));
    } catch (e) {}
  }

  void onSelectCe(
    BMSelectCeEvent event,
    Emitter<BulkMappingState> emit,
  ) {
    emit.call(state.copyWith(selectCeStatus: BlocStatus.loading));
    emit.call(state.copyWith(selectCeStatus: BlocStatus.success, selectedCe: event.selectedCe));

    /// update all the changes made into [state.filteredUnMappedAtmList] to the [state.unMappedAtmList]
    var updatedAtmList = state.unMappedAtmList.map((e) {
      var atm = state.filteredUnMappedAtmList.firstWhereOrNull((element) => element.atmCode == e.atmCode);
      if (atm != null) return atm;
      return e;
    }).toList();

    var atmCodeList =
        updatedAtmList.where((atm) => atm.isSelected!.value == false || atm.assignedCe == state.selectedCe?.fullName).map((e) => e.atmCode).toList();

    print("atm code list $atmCodeList");
    var unMappedEntity =
        UnMappedAtmDistanceEntity(ceUsername: state.exitedCeDetailsModel!.userName, newMappedCe: event.selectedCe.userName, atmCodeList: atmCodeList);

    add(BMGetAtmsDistanceEvent(unMappedAtmDistanceEntity: unMappedEntity));
  }

  void getExitedCeDetailsList(
    BMGetExitedCeListEvent event,
    Emitter<BulkMappingState> emit,
  ) async {
    try {
      print("getExitedCeDetailsList called");
      emit.call(state.copyWith(exitedCeDetailsStatus: BlocStatus.loading));

      var entity = BulkCeUserDetailsEntity(
        excludeCeUsername: event.userName,
      );

      var response = await bmExitedCeDetailsListUc.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            exitedCeDetailsStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          var exitedCe = res.firstWhereOrNull((e) => e.userName == event.userName);
          print("exitedCeDetails: ${event.userName}");
          print("exitedCeDetails: ${exitedCe?.userName}");
          emit.call(state.copyWith(
            exitedCeDetailsStatus: BlocStatus.success,
            exitedCeDetailsModel: exitedCe,
          ));
        },
      );
    } catch (e) {
      state.copyWith(exitedCeDetailsStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  // void selectFilter(
  //   BMSelectFilterEvent event,
  //   Emitter<BulkMappingState> emit,
  // ) {
  //   try {
  //     log("selectFilter called - ${event.selectedFilterVars.toString()}");
  //     emit.call(state.copyWith(unMappedAtmListStatus: BlocStatus.loading));
  //
  //     var filteredList = state.unMappedAtmList.where((e) => e.atmCode.toLowerCase().contains(event.search.toLowerCase())).toList();
  //
  //     emit.call(state.copyWith(unMappedAtmListStatus: BlocStatus.success, filteredUnMappedAtmList: filteredList));
  //   } catch (e) {
  //     state.copyWith(unMappedAtmListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
  //   }
  // }

  void getAllCeUsers(
    BMGetAllCeUsersEvent event,
    Emitter<BulkMappingState> emit,
  ) async {
    try {
      print("getAllCeUsers called");
      emit.call(state.copyWith(bulkUserListStatus: BlocStatus.loading));

      var entity = BulkCeUserDetailsEntity(
        excludeCeUsername: event.userName,
      );

      var response = await bmAllCeUserListUc.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            bulkUserListStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            bulkUserListStatus: BlocStatus.success,
            bulkUserList: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(bulkUserListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getUnMappedAtmsInitial(
    BMGetUnMappedAtmsEvent event,
    Emitter<BulkMappingState> emit,
  ) async {
    try {
      print("getUnMappedAtmsInitial called");
      emit.call(state.copyWith(unMappedAtmListStatus: BlocStatus.loading));

      var entity = BulkCeUserDetailsEntity(
        excludeCeUsername: event.userName,
      );

      var response = await bmGetUnMappedAtmsUc.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            unMappedAtmListStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(unMappedAtmListStatus: BlocStatus.success, filteredUnMappedAtmList: res, unMappedAtmList: res));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(unMappedAtmListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getAtmListWithDistance(
    BMGetAtmsDistanceEvent event,
    Emitter<BulkMappingState> emit,
  ) async {
    try {
      print("getAtmListWithDistance called");
      emit.call(state.copyWith(unMappedAtmListStatus: BlocStatus.loading));

      var entity = event.unMappedAtmDistanceEntity;

      var response = await bmGetAtmsDistanceUc.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            unMappedAtmListStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          var listFromApi = res.map((e) {
            var atm = state.selectedCe!.atmList!.value.firstWhereOrNull(
              (element) => element.atmCode == e.atmCode,
            );
            if (atm != null) {
              return atm;
            }
            return e;
          }).toList();
          var listOfOtherUsers = state.bulkUserList.fold(
            <UnMappedAtmModel>[],
            (previousValue, element) {
              if (element.userId != state.selectedCe?.userId) {
                previousValue.addAll(element.atmList?.value ?? []);
              }
              return previousValue;
            },
          );

          print("List of other user ${listOfOtherUsers.map((e) => e.toJson()).toList()}");

          var combinedList = <UnMappedAtmModel>[...listFromApi, ...listOfOtherUsers];

          emit.call(state.copyWith(
            unMappedAtmListStatus: BlocStatus.success,
            unMappedAtmList: combinedList,
          ));

          add(const BMSearchAndFilterAtmsEvent());
        },
      );
    } catch (e) {
      state.copyWith(unMappedAtmListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void bulkAssignAtms(
    BMAssignAtmsEvent event,
    Emitter<BulkMappingState> emit,
  ) async {
    try {
      print("bulkAssignAtms called");
      emit.call(state.copyWith(unMappedAtmListStatus: BlocStatus.loading));

      var mappingList = event.ceMappingPreviewModel.ceAtmMappedList
          .map(
            (e) => Mapping(ceId: state.exitedCeDetailsModel!.userId, tempMappedCeId: e.ceId ?? -1, atmList: e.atms.split(", ")),
          )
          .toList();
      var entity = AssignedAtmEntity(
        leaveId: state.exitedCeDetailsModel!.leaveId,
        mappedType: "4",
        mappings: mappingList,
      );

      var response = await bmAssignAtmsUc.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            unMappedAtmListStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            unMappedAtmListStatus: BlocStatus.success,
            isAssignSuccess: true,
          ));
        },
      );
    } catch (e) {
      state.copyWith(unMappedAtmListStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
