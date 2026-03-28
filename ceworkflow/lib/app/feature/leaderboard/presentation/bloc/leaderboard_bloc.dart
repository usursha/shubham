
import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/enums/leaderboard_filter_enum.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_request_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_request_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/apply_filter_data_usecase.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/load_filter_data_usecase.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/month_year_load_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

import 'leaderboard_event.dart';
import 'leaderboard_state.dart';

class LeaderBoardBloc extends Bloc<LeaderBoardEvent, LeaderBoardState> {
  MonthYearUseCase monthYearUseCase;
  LoadFilterDataUseCase loadFilterDataUseCase;
  ApplyFilterDataUseCase applyFilterDataUseCase;

  LeaderBoardBloc({required this.monthYearUseCase,required this.loadFilterDataUseCase, required this.applyFilterDataUseCase}) :
  super(const LeaderBoardState(),) {
    on<MonthYearLoadEvent>(monthYearLoadEvent);
    on<RoleTabChangeEvent>(roleTabChangeEvent);
    on<FilterTabChangeEvent>(filterTabChangeEvent);
    on<DateDropdownChangeEvent>(dateDropdownChangeEvent);
    on<MonthYearDropdownSelectionEvent>(monthYearDropdownSelectionEvent);
    on<LoadFilterDataEvent>(getFilterDataEvent);
    on<FilterSortChangeEvent>(filterSortChangeEvent);
    on<ZoneFilterChangeEvent>(zoneFilterChangeEvent);
    on<StateFilterChangeEvent>(stateFilterChangeEvent);
    on<StateSearchOnChangeEvent>(stateSearchOnChangeEvent);
    on<CityFilterChangeEvent>(cityFilterChangeEvent);
    on<CitySearchOnChangeEvent>(citySearchOnChangeEvent);
    on<ApplyFilterDataEvent>(applyFilterDataEvent);
    on<AppendLazyLoaderDataEvent>(appendLazyLoaderDataEvent);
    on<ClearFilterEvent>(clearFilterEvent);
    on<CancelFilterEvent>(cancelFilterEvent);
    on<MonthBottomSheetToggleEvent>(monthBottomSheetToggleEvent);
    on<FilterSelectedItemCountEvent>(filterSelectedItemCountEvent);
    on<MonthClearEvent>(monthClearEvent);
  }

  void filterSelectedItemCountEvent(FilterSelectedItemCountEvent event, Emitter<LeaderBoardState> emit,) async
  {
    List<ZoneDataList> zoneList = [];
    List<StateDtoList> stateList = [];
    List<CityDataDtoList> cityList = [];
    zoneList = state.selectedZoneFilter == null ? [] : state.loadFilterDataEntity!.zoneDataList.where((a) => state.selectedZoneFilter!.any((b) => b.id == a.id)).toList();
    stateList = state.selectedStateFilter == null ? [] : state.loadFilterDataEntity!.stateDtoList.where((a) => state.selectedStateFilter!.any((b) => b.id == a.id)).toList();
    cityList = state.selectedCityFilter == null ? [] : state.loadFilterDataEntity!.cityDataDtoList.where((a) => state.selectedCityFilter!.any((b) => b.id == a.id)).toList();
    emit(state.copyWith(selectedZoneFilter: zoneList, selectedStateFilter: stateList, selectedCityFilter: cityList),);
  }
  void monthBottomSheetToggleEvent(MonthBottomSheetToggleEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(isMonthBottomSheetOpen: !state.isMonthBottomSheetOpen),);
  }
  void monthClearEvent(MonthClearEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(monthYearSelection: state.selectedDate),);
  }
  void roleTabChangeEvent(RoleTabChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(isTabUpdate: true),);
    emit(state.copyWith(selectedRole: event.role,isTabUpdate: false),);
    add(ClearFilterEvent());
    add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
  }

  void clearFilterEvent(ClearFilterEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(selectedSortFilter: CommonStrings.LeaderboardDefaultSort,selectedFilterIndex: 0,selectedZoneFilter: [],selectedStateFilter: [],selectedCityFilter: []),);
    add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
    add(ApplyFilterDataEvent(searchTerm: ""));
  }

  void cancelFilterEvent(CancelFilterEvent event, Emitter<LeaderBoardState> emit,) async
  {
    String selectedSort = state.selectedSortFilter;
    List<ZoneDataList> zoneList = List.from(state.previousZoneFilter ?? []) ?? [];
    List<StateDtoList> stateList = List.from(state.previousStateFilter ?? []) ?? [];
    List<CityDataDtoList> cityList = List.from(state.previousCityFilter ?? []) ?? [];
    emit(state.copyWith(selectedFilterIndex: 0,selectedSortFilter: selectedSort,selectedZoneFilter: zoneList,selectedStateFilter: stateList,selectedCityFilter: cityList),);
    add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
  }


  void monthYearDropdownSelectionEvent(MonthYearDropdownSelectionEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(monthYearSelection: event.selectedDate),);
  }
  void dateDropdownChangeEvent(DateDropdownChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(isMonthYearUpdate: true),);
    emit(state.copyWith(selectedDate: event.selectedDate,isMonthYearUpdate: false),);
  }

  void filterTabChangeEvent(FilterTabChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(selectedFilterIndex: event.selectedFilterIndex),);
  }

  void zoneFilterChangeEvent(ZoneFilterChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(stateStatus: BlocStatus.loading),);
    List<ZoneDataList> zoneList = [];
    if(event.value != null)
    {
      zoneList = state.selectedZoneFilter ?? [];
      if(event.action)
      {
        zoneList.add(event.value!);
      }else{
        zoneList.removeWhere((user) => user.zoneData == event.value!.zoneData);
      }
    }
    emit(state.copyWith(selectedZoneFilter: zoneList,stateStatus: BlocStatus.success));
    add(FilterSelectedItemCountEvent());
    add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.zone));
  }

  void stateSearchOnChangeEvent(StateSearchOnChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(status: BlocStatus.loading),);
    List<StateDtoList> updatedList = [];
    if(event.searchTerm.isNotEmpty)
    {
      updatedList = state.loadFilterDataEntity!.stateDtoList.where((test) => test.stateData!.toLowerCase().contains(event.searchTerm.toLowerCase())).toList();
    }else{
      updatedList = state.loadFilterDataEntity!.stateDtoList;
    }
    emit(state.copyWith(stateFilter: updatedList,status: BlocStatus.success, isStateSearchError: updatedList.isEmpty ? true : false));
   // add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
  }

  void stateFilterChangeEvent(StateFilterChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(cityStatus: BlocStatus.loading),);
    List<StateDtoList> stateList = [];
    if(event.value != null)
    {
      stateList = state.selectedStateFilter ?? [];
      if(event.action)
      {
        stateList.add(event.value!);
      }else{
        stateList.removeWhere((user) => user.stateData == event.value!.stateData);
      }
    }
    emit(state.copyWith(selectedStateFilter: stateList,cityStatus: BlocStatus.success));
    add(FilterSelectedItemCountEvent());
    add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.state));
  }

  void citySearchOnChangeEvent(CitySearchOnChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(status: BlocStatus.loading),);
    List<CityDataDtoList> updatedList = [];
    if(event.searchTerm.isNotEmpty)
    {
      updatedList = state.loadFilterDataEntity!.cityDataDtoList.where((test) => test.cityData!.toLowerCase().contains(event.searchTerm.toLowerCase())).toList();
    }else{
      updatedList = state.loadFilterDataEntity!.cityDataDtoList;
    }
    emit(state.copyWith(cityFilter: updatedList,status: BlocStatus.success, isCitySearchError: updatedList.isEmpty ? true : false));
  }

  void cityFilterChangeEvent(CityFilterChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(status: BlocStatus.loading),);
    List<CityDataDtoList> cityList = [];
    if(event.value != null)
    {
      cityList = state.selectedCityFilter ?? [];
      if(event.action)
      {
        cityList.add(event.value!);
      }else{
        cityList.removeWhere((user) => user.cityData == event.value!.cityData);
      }
    }

    emit(state.copyWith(selectedCityFilter: cityList,status: BlocStatus.success));
    add(FilterSelectedItemCountEvent());
  }

  void filterSortChangeEvent(FilterSortChangeEvent event, Emitter<LeaderBoardState> emit,) async
  {
    emit(state.copyWith(selectedSortFilter: event.selectedSortFilter));
  }


  void monthYearLoadEvent(MonthYearLoadEvent event, Emitter<LeaderBoardState> emit,) async
  {
    try {
        emit(state.copyWith(monthYearStatus: BlocStatus.loading),);
        var response = await monthYearUseCase.call(params: UseCaseRequestModel());
        response.fold(
          (fail) => emit(
            state.copyWith(
              monthYearStatus: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            emit(state.copyWith(
                monthYearStatus: BlocStatus.success,
              monthYearEntity: res,
              selectedDate: res.monthYearList.isEmpty ? null : res.monthYearList.first.monthyear, monthYearSelection: res.monthYearList.isEmpty ? null : res.monthYearList.first.monthyear
            ),);
            add(ApplyFilterDataEvent());
          }
        );

    } catch (e) {
      state.copyWith(monthYearStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void getFilterDataEvent(LoadFilterDataEvent event, Emitter<LeaderBoardState> emit,) async
  {
    try {
      if(event.leaderboardFilterEnum == LeaderboardFilterEnum.zone)
      {
        emit(state.copyWith(stateStatus: BlocStatus.loading,filterStatus: BlocStatus.loading),);
      }else if(event.leaderboardFilterEnum == LeaderboardFilterEnum.state)
      {
        emit(state.copyWith(cityStatus: BlocStatus.loading,filterStatus: BlocStatus.loading),);
      }
      String zoneList = "",stateList = "",cityList = "";
      zoneList = state.selectedZoneFilter == null ? "" : state.selectedZoneFilter!.map((item) => item.id).join(",");
      stateList = state.selectedStateFilter == null ? "" : state.selectedStateFilter!.map((item) => item.id).join(",");
      cityList = state.selectedCityFilter == null ? "" : state.selectedCityFilter!.map((item) => item.id).join(",");

      var response = await loadFilterDataUseCase.call(params: UseCaseRequestModel(body: loadFilterDataRequestModelToJson(LoadFilterDataRequestModel(selectedZone: zoneList,  selectedState: stateList, selectedCity: cityList,role: state.selectedRole))));
      response.fold((fail) => emit(
            state.copyWith(
              filterStatus: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ), (res) {

                // List<StateDtoList> selectedState = state.selectedStateFilter ?? [];
                // selectedState.retainWhere((item) => res.stateDtoList.contains(item));
                // List<CityDataDtoList> selectedCity = state.selectedCityFilter ?? [];
                // selectedCity.retainWhere((item) => res.cityDataDtoList.contains(item));

                emit(state.copyWith(
                  filterStatus: BlocStatus.success,
                  stateStatus: BlocStatus.success,
                  cityStatus: BlocStatus.success,
                  loadFilterDataEntity: res,
                  stateFilter: res.stateDtoList,
                  cityFilter: res.cityDataDtoList,
                  selectedSortFilter: res.sortDataList == null ? CommonStrings.LeaderboardDefaultSort : res.sortDataList.first.sortData,
                  // selectedSortFilter: state.previousSortFilter,
                  // selectedZoneFilter: state.previousZoneFilter,
                  // selectedStateFilter: state.previousStateFilter,
                  // selectedCityFilter: state.previousCityFilter,
                  // selectedCityFilter: selectedCity,
                  // selectedStateFilter: selectedState
              ),);
                add(FilterSelectedItemCountEvent());
          }
      );

    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void applyFilterDataEvent(ApplyFilterDataEvent event, Emitter<LeaderBoardState> emit,) async
  {
    try {
        emit(state.copyWith(recordStatus: BlocStatus.loading,pageIndex: 0, previousSortFilter: state.selectedSortFilter,previousZoneFilter: state.selectedZoneFilter, previousStateFilter: state.previousStateFilter, previousCityFilter: state.selectedCityFilter),);
        String zoneList = state.selectedZoneFilter == null ? "" : state.selectedZoneFilter!.map((item) => item.id).join(",");
        String stateList = state.selectedStateFilter == null ? "" : state.selectedStateFilter!.map((item) => item.id).join(",");
        String cityList = state.selectedCityFilter == null ? "" : state.selectedCityFilter!.map((item) => item.id).join(",");

        int pageIndex = state.pageIndex + 1;
        var response = await applyFilterDataUseCase.call(params: UseCaseRequestModel(
            body: applyFilterDataRequestModelToJson(
                ApplyFilterDataRequestModel(
                  monthYear: state.selectedDate,
                  userType: state.selectedRole,
                  searchKeyword: event.searchTerm,
                  sortOrder: state.selectedSortFilter,
                  zoneList: zoneList.isEmpty ? null : zoneList,
                  stateList: stateList.isEmpty ? null : stateList,
                  cityList: cityList.isEmpty ? null : cityList,
                  pageIndex: pageIndex,
                  pageSize: 10,
                ))));
        response.fold((fail) => emit(
          state.copyWith(
            recordStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ), (res) {
          List<ZoneDataList> zoneList = List.from(state.selectedZoneFilter ?? []) ?? [];
          List<StateDtoList> stateList = List.from(state.selectedStateFilter ?? []) ?? [];
          List<CityDataDtoList> cityList = List.from(state.selectedCityFilter ?? []) ?? [];
          emit(state.copyWith(
              recordStatus: BlocStatus.success,
              applyFilterDataEntity: res,
              records: res.records,
              pageIndex: pageIndex,
              previousSortFilter: state.selectedSortFilter,
              previousZoneFilter: zoneList,
              previousStateFilter: stateList,
              previousCityFilter: cityList,
          ),);
        }
        );

    } catch (e) {
      state.copyWith(recordStatus: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void appendLazyLoaderDataEvent(AppendLazyLoaderDataEvent event, Emitter<LeaderBoardState> emit,) async
  {
    try {
      if(state.applyFilterDataEntity != null && (state.applyFilterDataEntity!.count / 10).ceil() >= state.pageIndex)
      {
        emit(state.copyWith(isLazyLoading: true),);
        String zoneList = state.selectedZoneFilter == null ? "" : state.selectedZoneFilter!.map((item) => item.id).join(",");
        String stateList = state.selectedStateFilter == null ? "" : state.selectedStateFilter!.map((item) => item.id).join(",");
        String cityList = state.selectedCityFilter == null ? "" : state.selectedCityFilter!.map((item) => item.id).join(",");

        int pageIndex = state.pageIndex + 1;
        var response = await applyFilterDataUseCase.call(params: UseCaseRequestModel(
            body: applyFilterDataRequestModelToJson(
                ApplyFilterDataRequestModel(
                  monthYear: state.selectedDate,
                  userType: state.selectedRole,
                  searchKeyword: event.searchTerm,
                  sortOrder: state.selectedSortFilter,
                  zoneList: zoneList.isEmpty || zoneList == "" ? null : zoneList,
                  stateList: stateList.isEmpty || stateList == "" ? null : stateList,
                  cityList: cityList.isEmpty || cityList == "" ? null : cityList,
                  pageIndex: pageIndex,
                  pageSize: 10,
                ))));
        response.fold((fail) => emit(
          state.copyWith(
              recordStatus: BlocStatus.error,
              errorMsg: fail.message,
              isLazyLoading: false
          ),
        ), (res) {
          List<LeaderBoardRecord> records = List.of(state.records)..addAll(res.records);
          Map<int, List<RankChild>> groupedByRank = {};
          for (var group in records) {
            if (!groupedByRank.containsKey(group.allIndiaRank)) {
              groupedByRank[group.allIndiaRank] = [];
            }
            groupedByRank[group.allIndiaRank]!.addAll(group.rankChildren);
          }
          List<LeaderBoardRecord> groupedList = groupedByRank.entries.map((entry) {
            return LeaderBoardRecord(
              allIndiaRank: entry.key,
              rankChildren: entry.value,
            );
          }).toList();
          emit(state.copyWith(
              recordStatus: BlocStatus.success,
              applyFilterDataEntity: res,
              records: groupedList,
              isLazyLoading: false,
              pageIndex: pageIndex
          ),);
        }
        );
      }

    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }
}