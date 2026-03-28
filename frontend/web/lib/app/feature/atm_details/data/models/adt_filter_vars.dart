import 'package:equatable/equatable.dart';
import 'ticket_aging.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

class ADTFilterVars extends Equatable {
  // NEW: Pagination & Search
  final int pageSize;
  final int pageNumber;
  final String? searchText;
  final String? atmId;

  // Sort & Filters
  final int? selectedSortId;
  final int? selectedTicketType;
  final List<CheckboxData>? selectedCategories;
  final List<CheckboxData>? selectedSubCategoryTypes;
  final List<CheckboxData>? selectedStatus;
  final List<CheckboxData>? selectedOwner;
  final List<CheckboxData>? selectedVendor;

  /// Range-related
  final RangeUnit rangeUnit;

  /// Ticket aging (hour range)
  final String? ticketAgingHr;
  final String? ticketAgingHrFrom;
  final String? ticketAgingHrTo;

  /// Ticket aging (day range)
  final String? ticketAgingDay;
  final String? ticketAgingDayStart;
  final String? ticketAgingDayEnd;

  /// Creation date
  final String? creationDate;
  final String? creationDateFrom;
  final String? creationDateTo;

  const ADTFilterVars({
    this.pageSize = 10,
    this.pageNumber = 1,
    this.searchText,
    this.atmId,
    this.selectedSortId,
    this.selectedTicketType,
    this.selectedCategories = const [],
    this.selectedSubCategoryTypes = const [],
    this.selectedStatus = const [],
    this.selectedOwner = const [],
    this.selectedVendor = const [],
    this.rangeUnit = RangeUnit.hours,
    this.ticketAgingHr,
    this.ticketAgingHrFrom,
    this.ticketAgingHrTo,
    this.ticketAgingDay,
    this.ticketAgingDayStart,
    this.ticketAgingDayEnd,
    this.creationDate,
    this.creationDateFrom,
    this.creationDateTo,
  });

  /// CopyWith
  ADTFilterVars copyWith({
    int? appliedFilterCount,
    int? pageSize,
    int? pageNumber,
    String? searchText,
    String? atmId,
    int? selectedSortId,
    int? selectedTicketType,
    List<CheckboxData>? selectedCategories,
    List<CheckboxData>? selectedSubCategoryTypes,
    List<CheckboxData>? selectedStatus,
    List<CheckboxData>? selectedOwner,
    List<CheckboxData>? selectedVendor,
    RangeUnit? rangeUnit,
    String? ticketAgingHr,
    String? ticketAgingHrFrom,
    String? ticketAgingHrTo,
    String? ticketAgingDay,
    String? ticketAgingDayStart,
    String? ticketAgingDayEnd,
    String? creationDate,
    String? creationDateFrom,
    String? creationDateTo,
  }) {
    return ADTFilterVars(
      pageSize: pageSize ?? this.pageSize,
      pageNumber: pageNumber ?? this.pageNumber,
      searchText: searchText ?? this.searchText,
      atmId: atmId ?? this.atmId,
      selectedSortId: selectedSortId ?? this.selectedSortId,
      selectedTicketType: selectedTicketType ?? this.selectedTicketType,
      selectedCategories: selectedCategories ?? this.selectedCategories,
      selectedSubCategoryTypes:
          selectedSubCategoryTypes ?? this.selectedSubCategoryTypes,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      selectedOwner: selectedOwner ?? this.selectedOwner,
      selectedVendor: selectedVendor ?? this.selectedVendor,
      rangeUnit: rangeUnit ?? this.rangeUnit,
      ticketAgingHr: ticketAgingHr ?? this.ticketAgingHr,
      ticketAgingHrFrom: ticketAgingHrFrom ?? this.ticketAgingHrFrom,
      ticketAgingHrTo: ticketAgingHrTo ?? this.ticketAgingHrTo,
      ticketAgingDay: ticketAgingDay ?? this.ticketAgingDay,
      ticketAgingDayStart: ticketAgingDayStart ?? this.ticketAgingDayStart,
      ticketAgingDayEnd: ticketAgingDayEnd ?? this.ticketAgingDayEnd,
      creationDate: creationDate ?? this.creationDate,
      creationDateFrom: creationDateFrom ?? this.creationDateFrom,
      creationDateTo: creationDateTo ?? this.creationDateTo,
    );
  }

  /// Factory for initial state
  factory ADTFilterVars.initial() => const ADTFilterVars(
        pageSize: 10,
        pageNumber: 1,
        searchText: null,
        atmId: null,
        selectedSortId: null,
        selectedTicketType: null,
        selectedCategories: [],
        selectedSubCategoryTypes: [],
        selectedStatus: [],
        selectedOwner: [],
        selectedVendor: [],
        rangeUnit: RangeUnit.hours,
        ticketAgingHr: null,
        ticketAgingHrFrom: null,
        ticketAgingHrTo: null,
        ticketAgingDay: null,
        ticketAgingDayStart: null,
        ticketAgingDayEnd: null,
        creationDate: null,
        creationDateFrom: null,
        creationDateTo: null,
      );

  int get appliedFilterCount {
    int count = 0;
    if (selectedCategories != null && selectedCategories!.isNotEmpty) {
      count++;
    }
    if (selectedSubCategoryTypes != null &&
        selectedSubCategoryTypes!.isNotEmpty) {
      count++;
    }
    if (selectedStatus != null && selectedStatus!.isNotEmpty) {
      count++;
    }
    if (selectedVendor != null && selectedVendor!.isNotEmpty) {
      count++;
    }

    if (selectedOwner != null && selectedOwner!.isNotEmpty) {
      count++;
    }
    return count;
  }

  /// Convert to JSON (matching API keys, lists joined by commas)
  Map<String, dynamic> toJson() {
    String? listToComma(List<CheckboxData>? list) =>
        (list == null || list.isEmpty)
            ? null
            : list.map((e) => e.label).join(',');

    return {
      "pageSize": pageSize,
      "pageNumber": pageNumber,
      "searchText": searchText,
      "atmId": atmId,
      "sort": selectedSortId,
      "category": listToComma(selectedCategories),
      "owner": listToComma(selectedOwner),
      "subCallType": listToComma(selectedSubCategoryTypes),
      "status": listToComma(selectedStatus),
      "vendor": listToComma(selectedVendor),
      "ticketAgingHr": ticketAgingHr,
      "ticketAgingHrFrom": ticketAgingHrFrom,
      "ticketAgingHrTo": ticketAgingHrTo,
      "ticketAgingDay": ticketAgingDay,
      "ticketAgingDayStart": ticketAgingDayStart,
      "ticketAgingDayEnd": ticketAgingDayEnd,
      "creationDate": creationDate,
      "creationDateFrom": creationDateFrom,
      "creationDateTo": creationDateTo,
    };
  }

  @override
  List<Object?> get props => [
        pageSize,
        pageNumber,
        searchText,
        atmId,
        selectedSortId,
        selectedTicketType,
        selectedCategories,
        selectedSubCategoryTypes,
        selectedStatus,
        selectedOwner,
        selectedVendor,
        rangeUnit,
        ticketAgingHr,
        ticketAgingHrFrom,
        ticketAgingHrTo,
        ticketAgingDay,
        ticketAgingDayStart,
        ticketAgingDayEnd,
        creationDate,
        creationDateFrom,
        creationDateTo,
      ];
}
