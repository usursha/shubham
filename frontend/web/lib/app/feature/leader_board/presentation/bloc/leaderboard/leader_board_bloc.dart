import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/leader_board/data/models/download_file_request.dart';
import 'package:ops360/app/feature/leader_board/data/models/filter_data_request.dart';
import 'package:ops360/app/feature/leader_board/data/models/filter_data_response.dart';
import 'package:ops360/app/feature/leader_board/data/models/leader_board_request.dart';
import 'package:ops360/app/feature/leader_board/domain/use_cases/leader_board_usecase.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_data_state.dart';
import 'package:universal_html/html.dart';

import '../../../../../../commons/download_file/download_file.dart';
import '../../../data/models/leader_board_response.dart';
import '../../../data/models/search_data_request_model.dart';
import '../../widgets/leader_board_filter_enum.dart';
import 'leader_board_event.dart';

class LeaderBoardBloc extends Bloc<LeaderBoardEvent, LeaderBoardState> {
  LeaderBoardDataUseCase leaderBoardUc;
  MonthListUseCase monthListUseCase;
  SearchItemDataUseCase searchItemDataUseCase;
  FilterDataUseCase filterDataUseCase;
  DownloadDataUseCase downloadDataUseCase;
  DownloadCsvDataUseCase downloadCsvDataUseCase;

  LeaderBoardBloc(
      {required this.leaderBoardUc,
      required this.monthListUseCase,
      required this.searchItemDataUseCase,
      required this.downloadDataUseCase,
      required this.filterDataUseCase,
      required this.downloadCsvDataUseCase})
      : super(LeaderBoardState(startController: TextEditingController(), endController: TextEditingController())) {
    on<LeaderBoardDataEvent>(getLeaderBoardDataEvent);
    on<MonthListEvent>(monthListEvent);
    on<RoleChangeEvent>(roleIndexChangeEvent);
    on<MonthChangeEvent>(monthChangeEvent);
    on<SearchItemEvent>(searchItemEvent);
    on<SearchedItemEvent>(searchDataEvent);
    on<LoadFilterDataEvent>(filterDataEvent);
    on<FilterTabChangeEvent>(selectedFilterTabEvent);
    on<SelectedRangeChangeEvent>(selectedRangeChangeEvent);
    on<SelectedSortIdChangeEvent>(selectedSortedIdChangeEvent);
    on<ZoneFilterChangeEvent>(zoneFilterChangeEvent);
    on<StateFilterChangeEvent>(stateFilterChangeEvent);
    on<StateSearchOnChangeEvent>(stateSearchOnChangeEvent);
    on<CitySearchOnChangeEvent>(citySearchOnChangeEvent);
    on<CityFilterChangeEvent>(cityFilterChangeEvent);
    on<CancelFilterEvent>(cancelFilterEvent);
    on<DownloadFileEvent>(downloadFileEvent);
    on<AppendLazyLoaderDataEvent>(appendLazyLoaderDataEvent);
    on<ClearFilterEvent>(clearFilterEvent);
    on<FlatIconButtonStatusEvent>(flatIconButtonStatusEvent);
    on<DownloadCsvFileEvent>(downloadCsvFileEvent);
    on<AddFlatIconButtonStatusEvent>(addFlatIconButtonStatusEvent);
    on<FilterCountEvent>(filterCountEvent);
    on<IsValidFilterEvent>(checkIfFilterValid);
  }

  getLeaderBoardDataEvent(LeaderBoardDataEvent leaderBoardDataEvent, Emitter<LeaderBoardState> emit) async {
    try {
      List<CityListElement> zoneList1 = List.from(state.selectedZoneFilter ?? []) ?? [];
      List<CityListElement> stateList1 = List.from(state.selectedStateFilter ?? []) ?? [];
      List<CityListElement> cityList1 = List.from(state.selectedCityFilter ?? []) ?? [];
      debugPrint("call>>>>>>>>>>>>> 3");
      int applyFilterCount = 0;
      if (zoneList1.isNotEmpty) {
        applyFilterCount++;
      }
      if (stateList1.isNotEmpty) {
        applyFilterCount++;
      }
      if (cityList1.isNotEmpty) {
        applyFilterCount++;
      }
      if ((state.selectedRangeValues?.start.toInt() ?? 0) >
              ((state.loadFilterDataEntity?.targetRange?.minAchieved ?? 0)) ||
          (state.selectedRangeValues?.end.toInt() ?? 0) <
              (state.loadFilterDataEntity?.targetRange?.maxAchieved ?? 200)) {
        applyFilterCount++;
      }
      emit(
        state.copyWith(
            leaderBoardDataStatus: BlocStatus.loading,
            recordStatus: BlocStatus.loading,
            pageIndex: 0,
            applyFilterCount: applyFilterCount,
            previousRangeValues: state.selectedRangeValues,
            previousSortFilter: state.selectedSortId,
            previousZoneFilter: state.selectedZoneFilter,
            previousStateFilter: state.previousStateFilter,
            previousCityFilter: state.selectedCityFilter),
      );
      String zoneList =
          state.selectedZoneFilter == null ? "" : state.selectedZoneFilter!.map((item) => item.id).join(",");
      String stateList =
          state.selectedStateFilter == null ? "" : state.selectedStateFilter!.map((item) => item.id).join(",");
      String cityList =
          state.selectedCityFilter == null ? "" : state.selectedCityFilter!.map((item) => item.id).join(",");
      debugPrint("call>>>>>>>>>>>>> 1");
      int pageIndex = state.pageIndex! + 1;
      var response = await leaderBoardUc.call(
          params: UseCaseRequestModel(
              body: leaderBoardRequestToJson(LeaderBoardRequest(
        monthYear: state.selectedMonth,
        userType: roleIndexChangeMap(state.slidingIndex!),
        searchKeyword: leaderBoardDataEvent.searchParameter ?? "",
        achievedMin: state.selectedRangeValues?.start.toInt() ?? 0,
        achievedMax: state.selectedRangeValues?.end.toInt() ?? 0,
        sortOrder: state.selectedSortId,
        zone: (state.selectedZoneFilter == null || state.selectedZoneFilter!.isEmpty) ? null : zoneList,
        state: (state.selectedStateFilter == null || state.selectedStateFilter!.isEmpty) ? null : stateList,
        city: (state.selectedCityFilter == null || state.selectedCityFilter!.isEmpty) ? null : cityList,
        pageIndex: pageIndex,
        pageSize: 10,
      ))));
      debugPrint("call>>>>>>>>>>>>> 2");
      response.fold(
          (fail) => emit(
                state.copyWith(
                  recordStatus: BlocStatus.error,
                  errorMsg: fail.message,
                ),
              ), (res) {
        List<CityListElement> zoneList = List.from(state.selectedZoneFilter ?? []) ?? [];
        List<CityListElement> stateList = List.from(state.selectedStateFilter ?? []) ?? [];
        List<CityListElement> cityList = List.from(state.selectedCityFilter ?? []) ?? [];
        emit(
          state.copyWith(
              leaderBoardDataStatus: BlocStatus.success,
              recordStatus: BlocStatus.success,
              leaderBoardEntity: res,
              children: res.leaderBoardDataList,
              pageIndex: pageIndex,
              previousSortFilter: state.selectedSortId,
              previousZoneFilter: zoneList,
              previousStateFilter: stateList,
              previousCityFilter: cityList),
        );
      });
    } catch (e, st) {
      debugPrint("call>>>>>>>>>>>>> 4$st");
      state.copyWith(status: BlocStatus.error, leaderBoardDataStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }

    // try {
    //   emit.call(state.copyWith(leaderBoardDataStatus: BlocStatus.loading));
    //
    //   var response = await leaderBoardUc.call(
    //       params: UseCaseRequestModel(
    //           body: leaderBoardRequestToJson(LeaderBoardRequest(
    //               monthYear: state.selectedMonth,
    //               userType: roleIndexChangeMap(state.slidingIndex!),
    //               searchKeyword: leaderBoardDataEvent.searchParameter ?? "",
    //               sortOrder: "desc",
    //               achievedMin: 0,
    //               achievedMax: 200,
    //               zone: null,
    //               state: null,
    //               city: null,
    //               pageIndex: 1,
    //               pageSize: 10))));
    //
    //   response.fold(
    //     (fail) => emit.call(
    //       state.copyWith(
    //         leaderBoardDataStatus: BlocStatus.error,
    //         errorMsg: fail.message,
    //       ),
    //     ),
    //     (res) {
    //       emit.call(state.copyWith(
    //         leaderBoardDataStatus: BlocStatus.success,
    //         leaderBoardEntity: res,
    //       ));
    //     },
    //   );
    // } catch (e, st) {
    //   log("$st");
    //   log("Error monthList bloc: $e");
    //   state.copyWith(leaderBoardDataStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    // }
  }

  void monthListEvent(MonthListEvent monthListEvent, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(monthListStatus: BlocStatus.loading));

      var response = await monthListUseCase.call(params: "");

      response.fold(
        (fail) => emit(
          state.copyWith(
            monthListStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          debugPrint("month entity success called.");
          emit(state.copyWith(
              monthListStatus: BlocStatus.success,
              monthListEntity: res,
              selectedMonth: res.monthModelList[0].displayMonth));
          add(SearchItemEvent());
          add(LeaderBoardDataEvent());
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(monthListStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void searchItemEvent(SearchItemEvent monthListEvent, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(searchItemStatus: BlocStatus.loading));

      var response = await searchItemDataUseCase.call(
          params: UseCaseRequestModel(
              body: searchItemsRequestToJson(SearchItemsRequest(
        monthYear: state.selectedMonth,
        userType: roleIndexChangeMap(state.slidingIndex!),
      ))));

      response.fold(
        (fail) => emit(
          state.copyWith(
            searchItemStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          debugPrint("month entity success called.");
          emit(state.copyWith(searchItemStatus: BlocStatus.success, searchItemEntity: res)
              //selectedMonth: DropdownModel(value: res.monthModelList[0].displayMonth, title: res.monthModelList[0].srno.toString()))
              );
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(searchItemStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void filterDataEvent(LoadFilterDataEvent event, Emitter<LeaderBoardState> emit) async {
    try {
      if (event.leaderboardFilterEnum == LeaderboardFilterEnum.zone) {
        emit(
          state.copyWith(stateStatus: BlocStatus.loading),
        );
      } else if (event.leaderboardFilterEnum == LeaderboardFilterEnum.state) {
        emit(
          state.copyWith(cityStatus: BlocStatus.loading),
        );
      }
      String zoneList = "", stateList = "", cityList = "";

      debugPrint("enclosed bloc clicked");
      zoneList = state.selectedZoneFilter == null ? "" : state.selectedZoneFilter!.map((item) => item.id).join(",");
      stateList = state.selectedStateFilter == null ? "" : state.selectedStateFilter!.map((item) => item.id).join(",");
      cityList = state.selectedCityFilter == null ? "" : state.selectedCityFilter!.map((item) => item.id).join(",");

      var response = await filterDataUseCase.call(
          params: UseCaseRequestModel(
              body: filterDataRequestToJson(FilterDataRequest(
                  zoneList: zoneList,
                  stateList: stateList,
                  cityList: cityList,
                  designation: roleIndexChangeMap(state.slidingIndex!)))));
      response.fold(
          (fail) => emit(
                state.copyWith(
                  status: BlocStatus.error,
                  errorMsg: fail.message,
                ),
              ), (res) {
        var selectedRangeValues = state.selectedRangeValues;
        // var selectedRangeValues = (event.leaderboardFilterEnum == LeaderboardFilterEnum.zone ||
        //         event.leaderboardFilterEnum == LeaderboardFilterEnum.state)
        //     ? state.selectedRangeValues
        //     : RangeValues(
        //         (res.targetRange?.minAchieved?.toDouble() ?? 0), (res.targetRange?.maxAchieved?.toDouble() ?? 0.0));
        state.startController.text = selectedRangeValues!.start.toStringAsFixed(0);
        state.endController.text = selectedRangeValues.end.toStringAsFixed(0);

        emit(
          state.copyWith(
            status: BlocStatus.success,
            stateStatus: BlocStatus.success,
            cityStatus: BlocStatus.success,
            filterDataEntity: res,
            selectedRangeValues: selectedRangeValues,
            stateFilter: res.stateList,
            cityFilter: res.cityList,
            // selectedSortFilter: res.sortDataList == null ? "Rank (High to Low)" : res.sortDataList.first.sortData,
            //selectedSortFilter: state.previousSortFilter,
            // selectedZoneFilter: state.previousZoneFilter,
            // selectedStateFilter: state.previousStateFilter,
            // selectedCityFilter: state.previousCityFilter
          ),
        );
      });
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  roleIndexChangeEvent(RoleChangeEvent roleChangeEvent, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      if (state.slidingIndex != roleChangeEvent.slidingIndex) {
        emit(state.copyWith(searchItem: ""));
      }
      emit(state.copyWith(slidingIndex: roleChangeEvent.slidingIndex));
      //  add(ClearFilterEvent());
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  monthChangeEvent(MonthChangeEvent monthChangeEvent, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(selectedMonth: monthChangeEvent.selectedMonth));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  searchDataEvent(SearchedItemEvent searchedItemEvent, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(searchItem: searchedItemEvent.searchItem));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  selectedFilterTabEvent(FilterTabChangeEvent filterTabEvent, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(selectedFilterTab: filterTabEvent.selectedFilterIndex));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  checkIfFilterValid(IsValidFilterEvent isValidFilterEvent, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(isValid: isValidFilterEvent.isValid));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  selectedRangeChangeEvent(SelectedRangeChangeEvent filterTabEvent, Emitter<LeaderBoardState> emit) async {
    debugPrint(
        "monthList in cubit Called ${filterTabEvent.selectedFilterTab!.start} - ${filterTabEvent.selectedFilterTab!.end}");
    try {
      emit(state.copyWith(selectedRangeValues: filterTabEvent.selectedFilterTab));

      add(FilterCountEvent());
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  selectedSortedIdChangeEvent(
      SelectedSortIdChangeEvent selectedSortedIdChangeEvent, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(state.copyWith(selectedSortId: selectedSortedIdChangeEvent.selectedSortId));
      //  add(FilterCountEvent());
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  zoneFilterChangeEvent(ZoneFilterChangeEvent selectedZones, Emitter<LeaderBoardState> emit) async {
    log("monthList in cubit Called");
    try {
      emit(
        state.copyWith(status: BlocStatus.loading),
      );
      emit(state.copyWith(status: BlocStatus.success, selectedZoneFilter: selectedZones.selectedZones));
      print("zoneFilterChangeEvent ");
      add(FilterCountEvent());
      add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.zone));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  void stateFilterChangeEvent(
    StateFilterChangeEvent event,
    Emitter<LeaderBoardState> emit,
  ) async {
    emit(
      state.copyWith(status: BlocStatus.loading),
    );
    emit(state.copyWith(selectedStateFilter: event.selectedStates, status: BlocStatus.success));
    add(FilterCountEvent());
    add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.state));
  }

  void stateSearchOnChangeEvent(
    StateSearchOnChangeEvent event,
    Emitter<LeaderBoardState> emit,
  ) async {
    emit(
      state.copyWith(status: BlocStatus.loading),
    );
    List<CityListElement> updatedList = [];
    if (event.searchTerm.isNotEmpty) {
      updatedList = state.loadFilterDataEntity!.stateList!
          .where((test) => test.name!.toLowerCase().contains(event.searchTerm.toLowerCase()))
          .toList();
    } else {
      updatedList = state.loadFilterDataEntity!.stateList ?? [];
    }
    emit(state.copyWith(
        stateFilter: updatedList, status: BlocStatus.success, isStateSearchError: updatedList.isEmpty ? true : false));
  }

  void citySearchOnChangeEvent(
    CitySearchOnChangeEvent event,
    Emitter<LeaderBoardState> emit,
  ) async {
    emit(
      state.copyWith(status: BlocStatus.loading),
    );
    List<CityListElement> updatedList = [];
    if (event.searchTerm.isNotEmpty) {
      updatedList = state.loadFilterDataEntity!.cityList!
          .where((test) => test.name!.toLowerCase().contains(event.searchTerm.toLowerCase()))
          .toList();
    } else {
      updatedList = state.loadFilterDataEntity!.cityList ?? [];
    }
    emit(state.copyWith(
        cityFilter: updatedList, status: BlocStatus.success, isCitySearchError: updatedList.isEmpty ? true : false));
  }

  void cityFilterChangeEvent(
    CityFilterChangeEvent event,
    Emitter<LeaderBoardState> emit,
  ) async {
    emit(
      state.copyWith(status: BlocStatus.loading),
    );
    emit(state.copyWith(selectedCityFilter: event.selectedCity, status: BlocStatus.success));
    add(FilterCountEvent());
  }

  void cancelFilterEvent(
    CancelFilterEvent event,
    Emitter<LeaderBoardState> emit,
  ) async {

    String selectedSort = state.previousSortFilter ?? "";
    List<CityListElement> zoneList = List.from(state.previousZoneFilter ?? []) ?? [];
    List<CityListElement> stateList = List.from(state.previousStateFilter ?? []) ?? [];
    List<CityListElement> cityList = List.from(state.previousCityFilter ?? []) ?? [];
    debugPrint("previous range values ${state.previousRangeValues}");
    RangeValues rangeValues = state.previousRangeValues ?? const RangeValues(0, 200);
    state.startController.text = rangeValues.start.toString();
    state.endController.text = rangeValues.end.toString();
    debugPrint("selectedSort $selectedSort");
    emit(
      state.copyWith(
          selectedSortId: selectedSort,
          selectedZoneFilter: zoneList,
          selectedStateFilter: stateList,
          selectedRangeValues: rangeValues,
          selectedCityFilter: cityList),
    );
   add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
    add(FilterCountEvent());
  }

  void downloadFileEvent(DownloadFileEvent event, Emitter<LeaderBoardState> emit) async {
    log("download data called");
    try {
      emit(state.copyWith(downloadExcelFileStatus: BlocStatus.loading));

      var response = await downloadDataUseCase.call(
          params: UseCaseRequestModel(
              body: downloadDocumentRequestToJson(DownloadDocumentRequest(
                  monthYear: state.selectedMonth, userType: roleIndexChangeMap(state.slidingIndex!)))));

      response.fold(
        (fail) => emit(
          state.copyWith(
            downloadExcelFileStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          bool result =
              DownloadFileFromResponse().downLoadFile1(base64Data: res.downloadData, extension: "incentive_data.xlsx");
          emit(state.copyWith(downloadExcelFileStatus: BlocStatus.success, downloadExcelFileEntity: res));
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(downloadExcelFileStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void downloadCsvFileEvent(DownloadCsvFileEvent event, Emitter<LeaderBoardState> emit) async {
    log("download data called");
    try {
      emit(state.copyWith(downloadCsvFileStatus: BlocStatus.loading));

      var response = await downloadCsvDataUseCase.call(
          params: UseCaseRequestModel(
              body: downloadDocumentRequestToJson(DownloadDocumentRequest(
                  monthYear: state.selectedMonth, userType: roleIndexChangeMap(state.slidingIndex!)))));

      response.fold(
        (fail) => emit(
          state.copyWith(
            downloadCsvFileStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          bool result =
              DownloadFileFromResponse().downLoadFile1(base64Data: res.downloadData, extension: "incentive_data.csv");
          emit(state.copyWith(downloadCsvFileStatus: BlocStatus.success, downloadExcelFileEntity: res));
        },
      );
    } catch (e, st) {
      log("$st");
      log("Error monthList bloc: $e");
      emit(state.copyWith(downloadExcelFileStatus: BlocStatus.error, errorMsg: 'Try Again Later'));
    }
  }

  void appendLazyLoaderDataEvent(
    AppendLazyLoaderDataEvent event,
    Emitter<LeaderBoardState> emit,
  ) async {
    try {
      if (state.leaderBoardEntity != null &&
          (state.leaderBoardEntity!.totalCount / 10).ceil().toInt() >= state.pageIndex!.toInt()) {
        emit(
          state.copyWith(isLazyLoading: true),
        );
        String zoneList =
            state.selectedZoneFilter == null ? "" : state.selectedZoneFilter!.map((item) => item.id).join(",");
        String stateList =
            state.selectedStateFilter == null ? "" : state.selectedStateFilter!.map((item) => item.id).join(",");
        String cityList =
            state.selectedCityFilter == null ? "" : state.selectedCityFilter!.map((item) => item.id).join(",");

        int pageIndex = state.pageIndex! + 1;
        var response = await leaderBoardUc.call(
            params: UseCaseRequestModel(
                body: leaderBoardRequestToJson(LeaderBoardRequest(
          monthYear: state.selectedMonth,
          userType: roleIndexChangeMap(state.slidingIndex!),
          searchKeyword: state.searchItem ?? "",
          achievedMin: state.selectedRangeValues?.start.toInt() ?? 0,
          achievedMax: state.selectedRangeValues?.end.toInt() ?? 0,
          sortOrder: state.selectedSortId,
          zone: (state.selectedZoneFilter == null || state.selectedZoneFilter!.isEmpty) ? null : zoneList,
          state: (state.selectedStateFilter == null || state.selectedStateFilter!.isEmpty) ? null : stateList,
          city: (state.selectedCityFilter == null || state.selectedZoneFilter!.isEmpty) ? null : cityList,
          pageIndex: pageIndex,
          pageSize: 10,
        ))));
        response.fold(
            (fail) => emit(
                  state.copyWith(recordStatus: BlocStatus.error, errorMsg: fail.message, isLazyLoading: false),
                ), (res) {
          List<LeaderBoardListdatum>? records = List.of(state.children ?? [])..addAll(res.leaderBoardDataList ?? []);
          Map<int, List<LeaderBoardInnerResponse>> groupedByRank = {};
          for (var group in records) {
            if (!groupedByRank.containsKey(group.allIndiaRank)) {
              groupedByRank[group.allIndiaRank!] = [];
            }
            groupedByRank[group.allIndiaRank]!.addAll(group.children ?? []);
          }
          List<LeaderBoardListdatum> groupedList = groupedByRank.entries.map((entry) {
            return LeaderBoardListdatum(
              allIndiaRank: entry.key,
              children: entry.value,
            );
          }).toList();
          emit(
            state.copyWith(
                recordStatus: BlocStatus.success,
                leaderBoardEntity: res,
                children: groupedList,
                isLazyLoading: false,
                pageIndex: pageIndex),
          );
        });
      }
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void clearFilterEvent(
    ClearFilterEvent event,
    Emitter<LeaderBoardState> emit,
  ) async {
    RangeValues rangeValues = const RangeValues(0, 200);

    emit(
      state.copyWith(
          selectedSortId: "1",
          selectedZoneFilter: [],
          selectedStateFilter: [],
          selectedCityFilter: [],
          selectedRangeValues: rangeValues,
          selectedFilterTab: 0),
    );
    add(FilterCountEvent());
    add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
    // add(LeaderBoardDataEvent(searchParameter: ""));
  }

  flatIconButtonStatusEvent(FlatIconButtonStatusEvent event, Emitter<LeaderBoardState> emit) async {
    try {
      emit(state.copyWith(isFloatIcon: event.isFlatIcon));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  addFlatIconButtonStatusEvent(AddFlatIconButtonStatusEvent event, Emitter<LeaderBoardState> emit) async {
    try {
      emit(state.copyWith(isFloatIcon: event.isFlatIcon));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  filterCountEvent(FilterCountEvent event, Emitter<LeaderBoardState> emit) async {
    try {
      List<CityListElement> zoneList = state.selectedZoneFilter ?? [];
      List<CityListElement> stateList = state.selectedStateFilter ?? [];
      List<CityListElement> cityList = state.selectedCityFilter ?? [];
      int count = 0;
      debugPrint("startData ${state.selectedRangeValues?.start}  endData${state.selectedRangeValues?.end}");
      if (state.selectedRangeValues != null) {
        if (state.selectedRangeValues?.start == 0 && state.selectedRangeValues?.end == 200) {
          debugPrint("range called Initial");
        } else {
          count++;
        }
      }
      if (zoneList.isNotEmpty) count++;
      if (stateList.isNotEmpty) count++;
      if (cityList.isNotEmpty) count++;

      emit(state.copyWith(filterCount: count));
    } catch (e, st) {
      log("$st");
      emit(state.copyWith(errorMsg: 'Try Again Later'));
    }
  }

  String roleIndexChangeMap(int index) {
    Map<int, String> map = {0: "CE", 1: "CM", 2: "SCM", 3: "ZH"};

    return map[index] ?? "";
  }
}
