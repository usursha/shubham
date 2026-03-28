part of 'atm_wise_report_bloc.dart';

class AtmWiseReportState extends StateWrapper {
  final BlocStatus reportGenerateStatus;
  final BlocStatus bulkGenerateStatus;
  final BlocStatus dateStatus;
  final BlocStatus searchStatus;
  final BlocStatus downloadCsvFileStatus;
  final BlocStatus downloadExcelFileStatus;
  final BlocStatus filterStatus;
  final AtmReportListModel? atmReportListModel;
  final String atmReportBulkDownloadURL;
  final List<String> atmReportSearchList;
  final AtmReportFilterModel? atmReportFilterModel;
  final String downloadLink;
  final int perPageRecords;
  final int pageNumber;
  final bool isAdvanceSearch;
  final List<String> searchList;
  final bool isFloatIcon;

  const AtmWiseReportState({
    super.status = BlocStatus.initial,
    this.dateStatus = BlocStatus.initial,
    this.reportGenerateStatus = BlocStatus.initial,
    this.bulkGenerateStatus = BlocStatus.initial,
    this.searchStatus = BlocStatus.initial,
    this.downloadCsvFileStatus = BlocStatus.initial,
    this.downloadExcelFileStatus = BlocStatus.initial,
    this.filterStatus = BlocStatus.initial,
    super.errorMsg = '',
    this.atmReportFilterModel,
    this.downloadLink = "",
    this.atmReportSearchList = const [],
    this.atmReportBulkDownloadURL = '',
    this.perPageRecords = 10,
    this.pageNumber = 0,
    this.isAdvanceSearch = false,
    this.searchList = const [],
    this.atmReportListModel,
    this.isFloatIcon = true,
  });

  @override
  List<Object?> get props => [
        status,
        isAdvanceSearch,
        errorMsg,
        dateStatus,
        downloadLink,
        bulkGenerateStatus,
        perPageRecords,
        searchStatus,
        filterStatus,
        atmReportSearchList,
        pageNumber,
        searchList,
        atmReportFilterModel,
        atmReportListModel,
        reportGenerateStatus,
        atmReportBulkDownloadURL,
        downloadExcelFileStatus,
        downloadCsvFileStatus,
        isFloatIcon
      ];

  AtmWiseReportState copyWith({
    BlocStatus? status,
    BlocStatus? reportGenerateStatus,
    BlocStatus? bulkGenerateStatus,
    BlocStatus? searchStatus,
    BlocStatus? dateStatus,
    BlocStatus? filterStatus,
    String? errorMsg,
    List<String>? searchList,
    int? selectedTab,
    int? perPageRecords,
    int? pageNumber,
    String? downloadLink,
    bool? isAdvanceSearch,
    DropdownModel? selectedBank,
    AtmReportListModel? atmReportListModel,
    String? atmReportBulkDownloadURL,
    List<String>? atmReportSearchList,
    AtmReportFilterModel? atmReportFilterModel,
    BlocStatus? downloadExcelFileStatus,
    BlocStatus? downloadCsvFileStatus,
    bool? isFloatIcon,
  }) {
    return AtmWiseReportState(
      status: status ?? super.status,
      perPageRecords: perPageRecords ?? this.perPageRecords,
      dateStatus: dateStatus ?? this.dateStatus,
      pageNumber: pageNumber ?? this.pageNumber,
      downloadLink: downloadLink ?? this.downloadLink,
      searchList: searchList ?? this.searchList,
      bulkGenerateStatus: bulkGenerateStatus ?? this.bulkGenerateStatus,
      filterStatus: filterStatus ?? this.filterStatus,
      isAdvanceSearch: isAdvanceSearch ?? this.isAdvanceSearch,
      reportGenerateStatus: reportGenerateStatus ?? this.reportGenerateStatus,
      atmReportSearchList: atmReportSearchList ?? this.atmReportSearchList,
      searchStatus: searchStatus ?? this.searchStatus,
      atmReportBulkDownloadURL: atmReportBulkDownloadURL ?? this.atmReportBulkDownloadURL,
      errorMsg: errorMsg ?? '',
      atmReportFilterModel: atmReportFilterModel ?? this.atmReportFilterModel,
      atmReportListModel: atmReportListModel ?? this.atmReportListModel,
      downloadExcelFileStatus: downloadExcelFileStatus ?? this.downloadExcelFileStatus,
      downloadCsvFileStatus: downloadCsvFileStatus ?? this.downloadCsvFileStatus,
      isFloatIcon: isFloatIcon ?? this.isFloatIcon,
    );
  }
}
