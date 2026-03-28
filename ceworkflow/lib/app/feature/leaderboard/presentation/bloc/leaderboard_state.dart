import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/apply_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/load_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/month_year_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class LeaderBoardState extends Equatable {
  final BlocStatus status;
  final BlocStatus monthYearStatus;
  final BlocStatus recordStatus;
  final BlocStatus filterStatus;
  final BlocStatus stateStatus;
  final BlocStatus cityStatus;
  final String errorMsg;
  final String selectedRole;
  final int selectedFilterIndex;
  final String selectedDate;
  final String monthYearSelection;
  final String selectedSortFilter;
  final String previousSortFilter;
  final List<ZoneDataList>? selectedZoneFilter;
  final List<StateDtoList>? selectedStateFilter;
  final List<CityDataDtoList>? selectedCityFilter;
  final List<ZoneDataList>? previousZoneFilter;
  final List<StateDtoList>? previousStateFilter;
  final List<CityDataDtoList>? previousCityFilter;
  final List<StateDtoList>? stateFilter;
  final List<CityDataDtoList>? cityFilter;
  final MonthYearEntity? monthYearEntity;
  final LoadFilterDataEntity? loadFilterDataEntity;
  final ApplyFilterDataEntity? applyFilterDataEntity;
  final bool isTabUpdate;
  final bool isMonthYearUpdate;
  final int pageIndex;
  final List<LeaderBoardRecord> records;
  final bool isLazyLoading;
  final bool isStateSearchError;
  final bool isCitySearchError;
  final bool isMonthBottomSheetOpen;

  const LeaderBoardState({
    this.status = BlocStatus.initial,
    this.monthYearStatus = BlocStatus.initial,
    this.recordStatus = BlocStatus.initial,
    this.filterStatus = BlocStatus.initial,
    this.stateStatus = BlocStatus.initial,
    this.cityStatus = BlocStatus.initial,
    this.errorMsg = '',
    this.selectedSortFilter = CommonStrings.LeaderboardDefaultSort,
    this.previousSortFilter = "",
    this.selectedRole = 'ce',
    this.selectedFilterIndex = 0,
    this.selectedDate = '',
    this.monthYearSelection = '',
    this.monthYearEntity,
    this.selectedZoneFilter,
    this.previousZoneFilter,
    this.loadFilterDataEntity,
    this.selectedStateFilter,
    this.previousStateFilter,
    this.stateFilter,
    this.selectedCityFilter,
    this.previousCityFilter,
    this.cityFilter,
    this.applyFilterDataEntity,
    this.isTabUpdate = false,
    this.isMonthYearUpdate = false,
    this.pageIndex = 0,
    this.records = const [],
    this.isLazyLoading = false,
    this.isStateSearchError = false,
    this.isCitySearchError = false,
    this.isMonthBottomSheetOpen = false,
  });

  @override
  List<Object?> get props => [
    status,
    monthYearStatus,
    filterStatus,
    stateStatus,
    cityStatus,
    monthYearEntity,
    loadFilterDataEntity,
    errorMsg,
    selectedRole,
    selectedFilterIndex,
    selectedDate,
    monthYearSelection,
    selectedSortFilter,
    previousSortFilter,
    selectedZoneFilter,
    previousZoneFilter,
    selectedStateFilter,
    previousStateFilter,
    stateFilter,
    selectedCityFilter,
    previousCityFilter,
    cityFilter,
    recordStatus,
    applyFilterDataEntity,
    isTabUpdate,
    isMonthYearUpdate,
    pageIndex,
    records,
    isLazyLoading,
    isStateSearchError,
    isCitySearchError,
    isMonthBottomSheetOpen
  ];

  LeaderBoardState copyWith({
    BlocStatus? status,
    BlocStatus? monthYearStatus,
    BlocStatus? recordStatus,
    BlocStatus? filterStatus,
    BlocStatus? stateStatus,
    BlocStatus? cityStatus,
    String? errorMsg,
    String? selectedRole,
    int? selectedFilterIndex,
    String? selectedDate,
    String? monthYearSelection,
    String? selectedSortFilter,
    String? previousSortFilter,
    List<ZoneDataList>? selectedZoneFilter,
    List<ZoneDataList>? previousZoneFilter,
    List<StateDtoList>? selectedStateFilter,
    List<StateDtoList>? previousStateFilter,
    List<StateDtoList>? stateFilter,
    List<CityDataDtoList>? selectedCityFilter,
    List<CityDataDtoList>? previousCityFilter,
    List<CityDataDtoList>? cityFilter,
    MonthYearEntity? monthYearEntity,
    LoadFilterDataEntity? loadFilterDataEntity,
    ApplyFilterDataEntity? applyFilterDataEntity,
    bool? isTabUpdate,
    bool? isMonthYearUpdate,
    int? pageIndex,
    List<LeaderBoardRecord>? records,
    bool? isLazyLoading,
    bool? isStateSearchError,
    bool? isCitySearchError,
    bool? isMonthBottomSheetOpen,
  }) {
    return LeaderBoardState(
      status: status ?? this.status,
      monthYearStatus: monthYearStatus ?? this.monthYearStatus,
      recordStatus: recordStatus ?? this.recordStatus,
      filterStatus: filterStatus ?? this.filterStatus,
      stateStatus: stateStatus ?? this.stateStatus,
      cityStatus: cityStatus ?? this.cityStatus,
      monthYearEntity: monthYearEntity ?? this.monthYearEntity,
      loadFilterDataEntity: loadFilterDataEntity ?? this.loadFilterDataEntity,
      errorMsg: errorMsg ?? this.errorMsg,
      selectedSortFilter: selectedSortFilter ?? this.selectedSortFilter,
      previousSortFilter: previousSortFilter ?? this.previousSortFilter,
      selectedRole: selectedRole ?? this.selectedRole,
      selectedFilterIndex: selectedFilterIndex ?? this.selectedFilterIndex,
      selectedDate: selectedDate ?? this.selectedDate,
      monthYearSelection: monthYearSelection ?? this.monthYearSelection,
      selectedZoneFilter: selectedZoneFilter ?? this.selectedZoneFilter,
      previousZoneFilter: previousZoneFilter ?? this.previousZoneFilter,
      selectedStateFilter: selectedStateFilter ?? this.selectedStateFilter,
      previousStateFilter: previousStateFilter ?? this.previousStateFilter,
      stateFilter: stateFilter ?? this.stateFilter,
      selectedCityFilter: selectedCityFilter ?? this.selectedCityFilter,
      previousCityFilter: previousCityFilter ?? this.previousCityFilter,
      cityFilter: cityFilter ?? this.cityFilter,
      applyFilterDataEntity: applyFilterDataEntity ?? this.applyFilterDataEntity,
      isTabUpdate: isTabUpdate ?? this.isTabUpdate,
      isMonthYearUpdate: isMonthYearUpdate ?? this.isMonthYearUpdate,
      pageIndex: pageIndex ?? this.pageIndex,
      records: records ?? this.records,
      isLazyLoading: isLazyLoading ?? this.isLazyLoading,
      isStateSearchError: isStateSearchError ?? this.isStateSearchError,
      isCitySearchError: isCitySearchError ?? this.isCitySearchError,
      isMonthBottomSheetOpen: isMonthBottomSheetOpen ?? this.isMonthBottomSheetOpen,
    );
  }
}

