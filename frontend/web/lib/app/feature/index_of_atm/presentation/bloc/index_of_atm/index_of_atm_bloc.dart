import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/bank_data_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_filter_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_filter_vars.dart';
import 'package:ops360/app/feature/index_of_atm/domain/entities/ioa_list_entity.dart';
import 'package:ops360/app/feature/index_of_atm/domain/entities/ioa_search_entity.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/get_all_atm_list_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/ioa_filter_data_uc.dart';
import 'package:ops360/app/feature/index_of_atm/domain/use_cases/ioa_get_search_list_uc.dart';

part 'index_of_atm_event.dart';
part 'index_of_atm_state.dart';

class IndexOfAtmBloc extends Bloc<IndexOfAtmEvent, IndexOfAtmState> {
  final GetAllATMListUc getAllATMListUc;
  final IOAFilterDataUC ioaFilterDataUC;
  final IOAGetSearchListUC ioaGetSearchListUC;
  IndexOfAtmBloc({
    required this.getAllATMListUc,
    required this.ioaFilterDataUC,
    required this.ioaGetSearchListUC,
  }) : super(IndexOfAtmState(
          status: BlocStatus.initial,
          filterVars: IOAFilterVars(
            selectedSortId: 0,
            selectedBanks: [],
            selectedGrade: [],
            selectedStatus: [],
            selectedUptimeStatus: [],
          ),
          searchController: TextEditingController(),
        )) {
    on<GetIndexOfATMListEvent>(getAllATMList);
    on<GetIndexOfATMFilterDataEvent>(getFilterData);
    on<SelectFilterEvent>(selectFilter);
    on<GetSearchDataEvent>(getSearchList);
    on<UpdatePageSizeEvent>(updatePageSize);
    on<PageChangeEvent>(onPageChange);
  }

  void updatePageSize(
    UpdatePageSizeEvent event,
    Emitter<IndexOfAtmState> emit,
  ) {
    emit.call(state.copyWith(status: BlocStatus.loading));
    emit.call(state.copyWith(status: BlocStatus.success, perPageRecords: event.pageSize));
  }

  void onPageChange(
    PageChangeEvent event,
    Emitter<IndexOfAtmState> emit,
  ) {
    emit.call(state.copyWith(status: BlocStatus.loading));
    emit.call(state.copyWith(status: BlocStatus.success, currentPage: event.pageIndex));
  }

  void getSearchList(
    GetSearchDataEvent event,
    Emitter<IndexOfAtmState> emit,
  ) async {
    try {
      emit.call(state.copyWith(searchStatus: BlocStatus.loading));

      var entity = IoaSearchEntity(
        bank: state.filterVars.selectedBanks.join(','),
        grade: state.filterVars.selectedGrade.join(','),
        status: state.filterVars.selectedStatus.join(','),
        uptimeStatus: state.filterVars.selectedUptimeStatus.join(','),
      );

      var response = await ioaGetSearchListUC.call(params: UseCaseRequestModel(body: entity.toRawJson()));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            searchStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          List<String> searchList = [];

          // var idList = [];
          var bankList = [];
          var addressList = [];

          searchList = res.map((e) {
            // idList.add(e.atmid);
            bankList.add(e.bankname);
            addressList.add(e.address);
            return e.atmid;
          }).toList();

          searchList.addAll([...bankList, ...addressList]);

          debugPrint("Serach list = $searchList");

          emit.call(state.copyWith(
            searchStatus: BlocStatus.success,
            searchList: searchList,
          ));
        },
      );
    } catch (e) {
      state.copyWith(searchStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void selectFilter(
    SelectFilterEvent event,
    Emitter<IndexOfAtmState> emit,
  ) {
    emit.call(state.copyWith(status: BlocStatus.loading));
    emit.call(state.copyWith(status: BlocStatus.success, filterVars: event.selectedFilterVars, currentPage: 1));
  }

  void getAllATMList(
    GetIndexOfATMListEvent event,
    Emitter<IndexOfAtmState> emit,
  ) async {
    try {
      print("getAllATMList called");
      emit.call(state.copyWith(status: BlocStatus.loading));

      var entity = IoaListEntity(
          pageNumber: state.currentPage,
          pageSize: state.perPageRecords,
          sortOption: state.filterVars.selectedSortId.toString(),
          bank: state.filterVars.selectedBanks.join(","),
          grade: state.filterVars.selectedGrade.join(","),
          status: state.filterVars.selectedStatus.join(","),
          uptimeStatus: state.filterVars.selectedUptimeStatus.join(","),
          searchText: state.searchController.text);

      var response = await getAllATMListUc.call(params: UseCaseRequestModel(body: entity.toRawJson()));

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
            atmList: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void getFilterData(
    GetIndexOfATMFilterDataEvent event,
    Emitter<IndexOfAtmState> emit,
  ) async {
    try {
      log("getFilterData called");
      emit.call(state.copyWith(filterStatus: BlocStatus.loading));

      var response = await ioaFilterDataUC.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            filterStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
              filterStatus: BlocStatus.success,
              filterModel: res,
              filterVars: state.filterVars.copyWith(selectedSortId: res.sortIndexOfAtmFilters.first.sortId)));
        },
      );
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
      }
      state.copyWith(filterStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
