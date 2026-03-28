import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/filter_data_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/leader_board_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/month_list_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/search_item_entity.dart';
import 'package:universal_html/html.dart';

import '../../../data/models/filter_data_response.dart';
import '../../../data/models/leader_board_response.dart';

class LeaderBoardState extends Equatable {
  final LeaderBoardEntity? leaderBoardEntity;
  final MonthListEntity? monthListEntity;
  final String? errorMsg;
  final BlocStatus? monthListStatus;
  final BlocStatus? leaderBoardDataStatus;
  final BlocStatus? searchItemStatus;
  final TextEditingController? monthListController;
  final String? selectedMonth;
  final int? slidingIndex;
  final String? selectedRole;
  final SearchItemEntity? searchItemEntity;
  final String? searchItem;
  final BlocStatus? status;
  final FilterDataEntity? loadFilterDataEntity;
  final int? selectedFilterTab;
  final RangeValues? selectedRangeValues;
  final RangeValues? previousRangeValues;
  final String? selectedSortId;
  final List<CityListElement>? selectedZoneFilter;
  final List<CityListElement>? selectedStateFilter;
  final List<CityListElement>? selectedCityFilter;
  final List<CityListElement>? stateFilter;
  final List<CityListElement>? cityFilter;
  final List<CityListElement>? previousZoneFilter;
  final List<CityListElement>? previousStateFilter;
  final List<CityListElement>? previousCityFilter;
  final BlocStatus? stateStatus;
  final BlocStatus? cityStatus;
  final bool? isStateSearchError;
  final bool? isCitySearchError;
  final int selectedFilterIndex;
  final String selectedSortFilter; // Ensure this is included
  final int? pageIndex;
  final BlocStatus? recordStatus;
  final String? previousSortFilter;
  final DownloadFileEntity? downloadExcelFileEntity;
  final DownloadFileEntity? downloadCsvFileEntity;
  final BlocStatus? downloadExcelFileStatus;
  final BlocStatus? downloadCsvFileStatus;
  final bool? isLazyLoading;
  final List<LeaderBoardListdatum>? children;
  final bool isFloatIcon;
  final bool isAddFloatIcon;
  final int filterCount;
  final int applyFilterCount;
  final FocusNode? startFocus;
  final FocusNode? endFocus;
  final TextEditingController startController;
  final TextEditingController endController;
  final bool isValid;

  const LeaderBoardState(
      {this.leaderBoardEntity,
      this.monthListEntity,
      this.errorMsg,
      this.monthListController,
      this.selectedMonth,
      this.slidingIndex = 0,
      this.selectedFilterTab = 0,
      this.selectedRole,
      this.searchItemEntity,
      this.searchItem,
      this.monthListStatus = BlocStatus.initial,
      this.searchItemStatus = BlocStatus.initial,
      this.status = BlocStatus.initial,
      this.leaderBoardDataStatus = BlocStatus.initial,
      this.stateStatus = BlocStatus.initial,
      this.cityStatus = BlocStatus.initial,
      this.loadFilterDataEntity,
      this.selectedRangeValues = const RangeValues(0, 200),
      this.previousRangeValues = const RangeValues(0, 200),
      this.selectedSortId = "1",
      this.selectedZoneFilter,
      this.selectedCityFilter,
      this.selectedStateFilter,
      this.downloadExcelFileEntity,
      this.downloadCsvFileEntity,
      this.stateFilter,
      this.cityFilter,
      this.downloadExcelFileStatus = BlocStatus.initial,
      this.downloadCsvFileStatus = BlocStatus.initial,
      this.previousSortFilter,
      this.previousZoneFilter,
      this.previousStateFilter,
      this.previousCityFilter,
      this.isStateSearchError,
      this.isCitySearchError,
      this.selectedFilterIndex = 0,
      this.filterCount = 0,
      this.pageIndex,
      this.applyFilterCount = 0,
      this.recordStatus,
      this.isLazyLoading,
      this.children,
      this.isFloatIcon = true,
      this.isAddFloatIcon = true,
      this.selectedSortFilter = "Rank (High - Low)", // Ensure this is included
      this.isValid = true,
      required this.startController,
      required this.endController,
      this.startFocus,
      this.endFocus});

  @override
  List<Object?> get props => [
        leaderBoardEntity,
        monthListEntity,
        errorMsg,
        monthListStatus,
        leaderBoardDataStatus,
        selectedMonth,
        slidingIndex,
        selectedRole,
        searchItemStatus,
        searchItemEntity,
        status,
        loadFilterDataEntity,
        searchItem,
        selectedFilterTab,
        selectedRangeValues,
        selectedZoneFilter,
        selectedCityFilter,
        selectedStateFilter,
        stateFilter,
        cityFilter,
        previousZoneFilter,
        previousStateFilter,
        previousCityFilter,
        stateStatus,
        cityStatus,
        isStateSearchError,
        isCitySearchError,
        selectedFilterIndex,
        selectedSortFilter, // Ensure this is included
        pageIndex,
        recordStatus,
        previousSortFilter,
        selectedSortId,
        downloadExcelFileEntity,
        downloadCsvFileEntity,
        downloadExcelFileStatus,
        downloadCsvFileStatus,
        children,
        isLazyLoading,
        isFloatIcon,
        isAddFloatIcon,
        filterCount,
        startController,
        endController,
        isValid,
        applyFilterCount,
        previousRangeValues,
        startFocus,
        endFocus
      ];

  LeaderBoardState copyWith(
      {LeaderBoardEntity? leaderBoardEntity,
      MonthListEntity? monthListEntity,
      String? errorMsg,
      BlocStatus? monthListStatus,
      BlocStatus? leaderBoardDataStatus, // This should allow null
      BlocStatus? searchItemStatus,
      BlocStatus? status,
      String? searchItem,
      bool? isStateSearchError,
      FilterDataEntity? filterDataEntity,
      SearchItemEntity? searchItemEntity,
      String? selectedMonth,
      int? slidingIndex,
      String? selectedRole,
      int? selectedFilterTab,
      RangeValues? selectedRangeValues,
      String? selectedSortId,
      List<CityListElement>? selectedZoneFilter,
      List<CityListElement>? selectedStateFilter,
      List<CityListElement>? selectedCityFilter,
      List<CityListElement>? stateFilter,
      List<CityListElement>? cityFilter,
      List<CityListElement>? previousZoneFilter,
      List<CityListElement>? previousStateFilter,
      List<CityListElement>? previousCityFilter,
      BlocStatus? stateStatus,
      BlocStatus? cityStatus,
      bool? isCitySearchError,
      int? selectedFilterIndex,
      String? selectedSortFilter, // Ensure this is included
      int? pageIndex,
      int? applyFilterCount,
      BlocStatus? recordStatus,
      String? previousSortFilter,
      DownloadFileEntity? downloadExcelFileEntity,
      DownloadFileEntity? downloadCsvFileEntity,
      BlocStatus? downloadExcelFileStatus,
      bool? isLazyLoading,
      BlocStatus? downloadCsvFileStatus,
      List<LeaderBoardListdatum>? children,
      bool? isFloatIcon,
      bool? isAddFloatIcon,
      int? filterCount,
      TextEditingController? startController,
      TextEditingController? endController,
      bool? isValid,
      RangeValues? previousRangeValues}) {
    return LeaderBoardState(
        leaderBoardEntity: leaderBoardEntity ?? this.leaderBoardEntity,
        monthListEntity: monthListEntity ?? this.monthListEntity,
        errorMsg: errorMsg ?? this.errorMsg,
        monthListStatus: monthListStatus ?? this.monthListStatus,
        leaderBoardDataStatus: leaderBoardDataStatus ?? this.leaderBoardDataStatus, // Allow null
        searchItemStatus: searchItemStatus ?? this.searchItemStatus,
        status: status ?? this.status,
        searchItem: searchItem ?? this.searchItem,
        isStateSearchError: isStateSearchError ?? this.isStateSearchError,
        loadFilterDataEntity: filterDataEntity ?? this.loadFilterDataEntity,
        searchItemEntity: searchItemEntity ?? this.searchItemEntity,
        selectedMonth: selectedMonth ?? this.selectedMonth,
        slidingIndex: slidingIndex ?? this.slidingIndex,
        selectedRole: selectedRole ?? this.selectedRole,
        selectedFilterTab: selectedFilterTab ?? this.selectedFilterTab,
        selectedRangeValues: selectedRangeValues ?? this.selectedRangeValues,
        selectedSortId: selectedSortId ?? this.selectedSortId,
        selectedZoneFilter: selectedZoneFilter ?? this.selectedZoneFilter,
        selectedCityFilter: selectedCityFilter ?? this.selectedCityFilter,
        selectedStateFilter: selectedStateFilter ?? this.selectedStateFilter,
        cityFilter: cityFilter ?? this.cityFilter,
        stateFilter: stateFilter ?? this.stateFilter,
        stateStatus: stateStatus ?? this.stateStatus,
        previousZoneFilter: previousZoneFilter ?? this.previousZoneFilter,
        previousStateFilter: previousStateFilter ?? this.previousStateFilter,
        previousCityFilter: previousCityFilter ?? this.previousCityFilter,
        isCitySearchError: isCitySearchError ?? this.isCitySearchError,
        selectedFilterIndex: selectedFilterIndex ?? this.selectedFilterIndex,
        selectedSortFilter: selectedSortFilter ?? this.selectedSortFilter, // Ensure this is included
        pageIndex: pageIndex ?? this.pageIndex,
        recordStatus: recordStatus ?? this.recordStatus,
        previousSortFilter: previousSortFilter ?? this.previousSortFilter,
        downloadExcelFileEntity: downloadExcelFileEntity ?? this.downloadExcelFileEntity,
        downloadCsvFileEntity: downloadCsvFileEntity ?? this.downloadCsvFileEntity,
        downloadExcelFileStatus: downloadExcelFileStatus ?? this.downloadExcelFileStatus,
        downloadCsvFileStatus: downloadCsvFileStatus ?? this.downloadCsvFileStatus,
        isLazyLoading: isLazyLoading ?? this.isLazyLoading,
        children: children ?? this.children,
        cityStatus: cityStatus ?? this.cityStatus,
        isFloatIcon: isFloatIcon ?? this.isFloatIcon,
        isAddFloatIcon: isAddFloatIcon ?? this.isAddFloatIcon,
        filterCount: filterCount ?? this.filterCount,
        startController: startController ?? this.startController,
        endController: endController ?? this.endController,
        isValid: isValid ?? this.isValid,
        applyFilterCount: applyFilterCount ?? this.applyFilterCount,
        previousRangeValues: previousRangeValues ?? this.previousRangeValues);
  }
}
