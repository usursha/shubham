import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ticket_filter.dart';

class NotificationFilterSelection extends Equatable {
  final String selectedType;
  final int currentPage;
  final int pageSize;
  final SortOption? sortOption;
  final CreationDateOption? creationDateOption;
  final String? creationDateFrom;
  final String? creationDateTo;
  final String? searchQuery;

  const NotificationFilterSelection({
    this.selectedType = 'all',
    this.currentPage = 1,
    this.pageSize = 10,
    this.sortOption,
    this.creationDateOption,
    this.creationDateFrom,
    this.creationDateTo,
    this.searchQuery,
  });

  Map<String, dynamic> toJsonWithoutPagination() {
    return {
      if (selectedType != 'all') 'type': selectedType.toUpperCase(),
      'creationDateId': creationDateOption?.creationDateId,
      'sortOption': sortOption?.sortId,
      'searchBy': searchQuery,
      'fromDate': creationDateFrom,
      'toDate': creationDateTo,
    };
  }

  Map<String, dynamic> toJsonWithPagination() {
    return {
      if (selectedType != 'all') 'type': selectedType.toUpperCase(),
      'creationDateId': creationDateOption?.creationDateId,
      'sortOption': sortOption?.sortId,
      'pageNumber': currentPage,
      'pageSize': pageSize,
      'searchBy': searchQuery,
      'fromDate': creationDateFrom,
      'toDate': creationDateTo,
    };
  }

  NotificationFilterSelection copyWith({
    String? selectedType,
    int? currentPage,
    int? pageSize,
    SortOption? sortOption,
    CreationDateOption? creationDate,
    String? creationDateFrom,
    String? creationDateTo,
    String? searchQuery,
  }) {
    return NotificationFilterSelection(
      selectedType: selectedType ?? this.selectedType,
      currentPage: currentPage ?? this.currentPage,
      pageSize: pageSize ?? this.pageSize,
      sortOption: sortOption ?? this.sortOption,
      creationDateOption: creationDate ?? this.creationDateOption,
      creationDateFrom: creationDateFrom ?? this.creationDateFrom,
      creationDateTo: creationDateTo ?? this.creationDateTo,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  int get activeFilterCount {
    int count = 0;
    if (sortOption != null) count++;
    if (creationDateOption != null) count++;
    return count;
  }

  @override
  List<Object?> get props => [
        selectedType,
        currentPage,
        pageSize,
        sortOption,
        creationDateOption,
        creationDateFrom,
        creationDateTo,
        searchQuery,
      ];

  /// 0 = all,  1 = ticket, 2 = announcement
  int get selectedTypeIndex {
    switch (selectedType.toLowerCase()) {
      case 'all':
        return 0;
      case 'ticket':
        return 1;
      case 'announcement':
        return 2;
      default:
        return 0;
    }
  }

  /// 0 = all, 1 = ticket, 2 = announcement
  static String getTypeFromIndex(int index) {
    switch (index) {
      case 0:
        return 'all';
      case 1:
        return 'ticket';
      case 2:
        return 'leave';
      default:
        return 'all';
    }
  }

  bool get hasFilters {
    return sortOption != null || creationDateOption != null || (searchQuery != null && searchQuery!.trim().isNotEmpty);
  }
}
