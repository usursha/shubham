import 'package:equatable/equatable.dart';

class DownTicketFiltersSelection extends Equatable {
  final String? startDate;
  final String? endDate;
  final String? ceFullName;
  final String? atmId;
  final String? bank;
  final String? status;
  final String? ticketNumber;
  final String? owner;
  final String? subCallType;
  final String? businessModel;
  final String? siteType;
  final String? etaDateTime;

  // Pagination & Sorting fields
  final int pageIndex;
  final int pageSize;
  final String? sortBy;

  final String? searchKey;

  const DownTicketFiltersSelection({
    this.startDate,
    this.endDate,
    this.ceFullName,
    this.atmId,
    this.bank,
    this.status,
    this.ticketNumber,
    this.owner,
    this.subCallType,
    this.businessModel,
    this.siteType,
    this.etaDateTime,
    this.pageIndex = 1,
    this.pageSize = 10,
    this.sortBy,
    this.searchKey,
  });

  @override
  List<Object?> get props => [
        startDate,
        endDate,
        ceFullName,
        atmId,
        bank,
        status,
        ticketNumber,
        owner,
        subCallType,
        businessModel,
        siteType,
        etaDateTime,
        pageIndex,
        pageSize,
        sortBy,
        searchKey,
      ];

  bool get isDateRangeSelected => startDate != null && endDate != null;

  // toJson for Filter payload (without pagination and sorting)
  Map<String, dynamic> toJsonFilter() => {
        'startDate': startDate ?? '',
        'endDate': endDate ?? '',
        // "startDate": "01 Jan 2024",
        // "endDate": "10 Aug 2025",
        'ceFullName': ceFullName ?? '',
        'atmId': atmId ?? '',
        'bank': bank ?? '',
        'status': status ?? '',
        'ticketNumber': ticketNumber ?? '',
        'owner': owner ?? '',
        'subCallType': subCallType ?? '',
        'businessModel': businessModel ?? '',
        'siteType': siteType ?? '',
        'etaDateTime': etaDateTime ?? '',
      };

  // toJson for Data payload (includes pagination and sorting)
  Map<String, dynamic> toJsonData() => {
        'startDate': startDate ?? '',
        'endDate': endDate ?? '',
        // "startDate": "01 Jan 2024",
        // "endDate": "10 Aug 2025",
        'ceFullName': ceFullName ?? '',
        'atmId': atmId ?? '',
        'bank': bank ?? '',
        'status': status ?? '',
        'ticketNumber': ticketNumber ?? '',
        'owner': owner ?? '',
        'subCallType': subCallType ?? '',
        'businessModel': businessModel ?? '',
        'siteType': siteType ?? '',
        'etaDateTime': etaDateTime ?? '',
        'pageIndex': pageIndex,
        'pageSize': pageSize,
        'sortby': sortBy ?? '',
        "searchkey": searchKey ?? ''
      };

  Map<String, dynamic> toSearchData() => {
        'startDate': startDate ?? '',
        'endDate': endDate ?? '',
        // "startDate": "01 Jan 2024",
        // "endDate": "10 Aug 2025",
        "searchkey": '',
        'ceFullName': ceFullName ?? '',
        'atmId': atmId ?? '',
        'bank': bank ?? '',
        'status': status ?? '',
        'ticketNumber': ticketNumber ?? '',
        'owner': owner ?? '',
        'subCallType': subCallType ?? '',
        'businessModel': businessModel ?? '',
        'siteType': siteType ?? '',
        'etaDateTime': etaDateTime ?? '',
        'pageIndex': pageIndex,
        'pageSize': pageSize,
        'sortby': sortBy ?? '',
      };

  Map<String, dynamic> toExportReportData() => {
        'startDate': startDate ?? '',
        'endDate': endDate ?? '',
        // "startDate": "01 Jan 2024",
        // "endDate": "10 Aug 2025",
      };

  DownTicketFiltersSelection copyWith({
    String? startDate,
    String? endDate,
    String? ceFullName,
    String? atmId,
    String? bank,
    String? status,
    String? ticketNumber,
    String? owner,
    String? subCallType,
    String? businessModel,
    String? siteType,
    String? etaDateTime,
    int? pageIndex,
    int? pageSize,
    String? sortBy,
    String? searchKey,
  }) {
    return DownTicketFiltersSelection(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      ceFullName: ceFullName ?? this.ceFullName,
      atmId: atmId ?? this.atmId,
      bank: bank ?? this.bank,
      status: status ?? this.status,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      owner: owner ?? this.owner,
      subCallType: subCallType ?? this.subCallType,
      businessModel: businessModel ?? this.businessModel,
      siteType: siteType ?? this.siteType,
      etaDateTime: etaDateTime ?? this.etaDateTime,
      pageIndex: pageIndex ?? this.pageIndex,
      pageSize: pageSize ?? this.pageSize,
      sortBy: sortBy ?? this.sortBy,
      searchKey: searchKey ?? this.searchKey,
    );
  }

  int get getAdvanceSearchCount {
    int count = 0;
    if (businessModel != null) count++;
    if (siteType != null) count++;
    if (etaDateTime != null) count++;
    if (sortBy != null) count++;
    return count;
  }

  @override
  String toString() {
    return 'DownTicketFiltersSelection('
        'startDate: $startDate, '
        'endDate: $endDate, '
        'ceFullName: $ceFullName, '
        'atmId: $atmId, '
        'bank: $bank, '
        'status: $status, '
        'ticketNumber: $ticketNumber, '
        'owner: $owner, '
        'subCallType: $subCallType, '
        'businessModel: $businessModel, '
        'siteType: $siteType, '
        'etaDateTime: $etaDateTime, '
        'pageIndex: $pageIndex, '
        'pageSize: $pageSize, '
        'sortBy: $sortBy, '
        'searchKey: $searchKey'
        "getAdvanceSearchCount: $getAdvanceSearchCount"
        ')';
  }
}
