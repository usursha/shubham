// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_with_count_model.dart';

import '../../../../../../Common_Widgets/filter_widgets/models/filter_models.dart';

class TemporaryAutoMappingFilterSelections extends Equatable {
  final List<CheckboxData2> bankFilters;
  final List<CheckboxData2> cityFilters;
  final int pageNumber;
  final int pageSize;
  final int totalRecords;
  final String? searchQuery;
  final String? sortBy;
  final DropdownItemWithCountModel? selectedCE;

  const TemporaryAutoMappingFilterSelections({
    this.bankFilters = const [],
    this.cityFilters = const [],
    this.pageNumber = 1,
    this.pageSize = 10,
    this.totalRecords = 0,
    this.searchQuery,
    this.sortBy,
    this.selectedCE,
  });

  // copyWith method
  TemporaryAutoMappingFilterSelections copyWith({
    List<CheckboxData2>? bankFilters,
    List<CheckboxData2>? cityFilters,
    int? pageNumber,
    int? pageSize,
    int? totalRecords,
    String? searchQuery,
    String? sortBy,
    DropdownItemWithCountModel? selectedCE,
  }) {
    print('Copying TemporaryAutoMappingFilterSelections with: '
        'bankFilters: ${bankFilters?.length ?? this.bankFilters.length}, '
        'cityFilters: ${cityFilters?.length ?? this.cityFilters.length}, '
        'pageNumber: ${pageNumber ?? this.pageNumber}, '
        'pageSize: ${pageSize ?? this.pageSize}, '
        'totalRecords: ${totalRecords ?? this.totalRecords}, '
        'searchQuery: ${searchQuery ?? this.searchQuery}, '
        'sortBy: ${sortBy ?? this.sortBy}, '
        'selectedCE: ${selectedCE ?? this.selectedCE}');
    return TemporaryAutoMappingFilterSelections(
      bankFilters: bankFilters ?? this.bankFilters,
      cityFilters: cityFilters ?? this.cityFilters,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      totalRecords: totalRecords ?? this.totalRecords,
      searchQuery: searchQuery ?? this.searchQuery,
      sortBy: sortBy ?? this.sortBy,
      selectedCE: selectedCE ?? this.selectedCE,
    );
  }

  // Factory constructor for initial/empty state
  factory TemporaryAutoMappingFilterSelections.initial() {
    return const TemporaryAutoMappingFilterSelections(
      bankFilters: [],
      cityFilters: [],
      pageNumber: 1,
      pageSize: 10,
      totalRecords: 0,
      searchQuery: null,
      sortBy: null,
      selectedCE: null,
    );
  }

  // Helper methods for pagination
  bool get hasNextPage => (pageNumber * pageSize) < totalRecords;
  bool get hasPreviousPage => pageNumber > 1;
  int get totalPages => (totalRecords / pageSize).ceil();
  int get startRecord => ((pageNumber - 1) * pageSize) + 1;
  int get endRecord => (pageNumber * pageSize) > totalRecords ? totalRecords : (pageNumber * pageSize);

  // Helper methods for filter management
  List<CheckboxData2> get selectedBankFilters => bankFilters.where((filter) => filter.isChecked).toList();
  List<CheckboxData2> get selectedCityFilters => cityFilters.where((filter) => filter.isChecked).toList();
  bool get hasActiveFilters => selectedBankFilters.isNotEmpty || selectedCityFilters.isNotEmpty || searchQuery?.isNotEmpty == true;
  int get activeFilterCount {
    int count = 0;
    if (selectedBankFilters.isNotEmpty) count++;
    if (selectedCityFilters.isNotEmpty) count++;
    return count;
  }

  @override
  List<Object?> get props => [
        bankFilters,
        cityFilters,
        pageNumber,
        pageSize,
        totalRecords,
        searchQuery,
        sortBy,
        selectedCE,
      ];

  @override
  String toString() {
    return 'TemporaryAutoMappingFilterSelections(bankFilters: ${bankFilters.length}, cityFilters: ${cityFilters.length}, pageNumber: $pageNumber, pageSize: $pageSize, totalRecords: $totalRecords, searchQuery: $searchQuery, sortBy: $sortBy)';
  }
}

class TemporaryAutoMappingCESortOption extends Equatable {
  final String? userName;
  final String fullName;
  final int mappedCount;
  final List<String> assignedATMs;
  final Color assignedColor;

  const TemporaryAutoMappingCESortOption({required this.assignedColor, required this.userName, required this.fullName, required this.mappedCount, required this.assignedATMs});

  @override
  List<Object?> get props => [userName, fullName, mappedCount, assignedATMs, assignedColor];

  TemporaryAutoMappingCESortOption copyWith({
    String? userName,
    String? fullName,
    int? assignedATMCount,
    List<String>? assignedATMs,
    Color? assignedColor,
  }) {
    return TemporaryAutoMappingCESortOption(
      userName: userName ?? this.userName,
      fullName: fullName ?? this.fullName,
      mappedCount: assignedATMCount ?? this.mappedCount,
      assignedATMs: assignedATMs ?? this.assignedATMs,
      assignedColor: assignedColor ?? this.assignedColor,
    );
  }
}
