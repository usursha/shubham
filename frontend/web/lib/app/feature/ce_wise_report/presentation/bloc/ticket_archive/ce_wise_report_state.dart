part of 'ce_wise_report_bloc.dart';

class CeWiseReportState extends StateWrapper {
  final CeWiseReportFilterEntity? ceWiseReportFilterEntity;
  final BlocStatus reportGenerateStatus;
  final BlocStatus bulkGenerateStatus;
  final BlocStatus dateStatus;
  final BlocStatus downloadStatus;
  final BlocStatus searchStatus;
  final CeWiseReportDataEntity? ceWiseReportDataEntity;
  final CeWiseReportDateEntity? ceWiseReportDateEntity;
  final CeWiseReportSearchEntity? ceWiseReportSearchEntity;
  final CeWiseReportDownloadEntity? ceWiseReportDownloadEntity;
  final String downloadLink;
  final int perPageRecords;
  final int pageNumber;
  final bool isAdvanceSearch;
  final List<String> searchList;

  const CeWiseReportState({
    super.status = BlocStatus.initial,
    this.dateStatus = BlocStatus.initial,
    this.reportGenerateStatus = BlocStatus.initial,
    this.bulkGenerateStatus = BlocStatus.initial,
    this.searchStatus = BlocStatus.initial,
    this.downloadStatus = BlocStatus.initial,
    super.errorMsg = '',
    this.ceWiseReportFilterEntity,
    this.ceWiseReportDownloadEntity,
    this.downloadLink = "",
    this.ceWiseReportSearchEntity,
    this.ceWiseReportDateEntity,
    this.perPageRecords = 10,
    this.pageNumber = 0,
    this.isAdvanceSearch = false,
    this.searchList = const [],
    this.ceWiseReportDataEntity,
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
        downloadStatus,
    ceWiseReportDownloadEntity,
        searchStatus,
        ceWiseReportSearchEntity,
        pageNumber,
        searchList,
        ceWiseReportFilterEntity,
        ceWiseReportDataEntity,
        reportGenerateStatus,
        ceWiseReportDateEntity
      ];

  CeWiseReportState copyWith({
    BlocStatus? status,
    BlocStatus? reportGenerateStatus,
    BlocStatus? bulkGenerateStatus,
    BlocStatus? searchStatus,
    BlocStatus? dateStatus,
    BlocStatus? downloadStatus,
    String? errorMsg,
    List<String>? searchList,
    int? selectedTab,
    int? perPageRecords,
    int? pageNumber,
    String? downloadLink,
    bool? isAdvanceSearch,
    DropdownModel? selectedBank,
    CeWiseReportFilterEntity? ceWiseReportFilterEntity,
    CeWiseReportSearchEntity? ceWiseReportSearchEntity,
    CeWiseReportDataEntity? ceWiseReportDataEntity,
    CeWiseReportDateEntity? ceWiseReportDateEntity,
    CeWiseReportDownloadEntity? ceWiseReportDownloadEntity,
  }) {
    return CeWiseReportState(
      status: status ?? super.status,
      perPageRecords: perPageRecords ?? this.perPageRecords,
      dateStatus: dateStatus ?? this.dateStatus,
      pageNumber: pageNumber ?? this.pageNumber,
      downloadLink: downloadLink ?? this.downloadLink,
      downloadStatus: downloadStatus ?? this.downloadStatus,
      searchList: searchList ?? this.searchList,
      bulkGenerateStatus: bulkGenerateStatus ?? this.bulkGenerateStatus,
      ceWiseReportDownloadEntity: ceWiseReportDownloadEntity ?? this.ceWiseReportDownloadEntity,
      isAdvanceSearch: isAdvanceSearch ?? this.isAdvanceSearch,
      reportGenerateStatus: reportGenerateStatus ?? this.reportGenerateStatus,
      ceWiseReportSearchEntity: ceWiseReportSearchEntity ?? this.ceWiseReportSearchEntity,
      searchStatus: searchStatus ?? this.searchStatus,
      ceWiseReportDateEntity: ceWiseReportDateEntity ?? this.ceWiseReportDateEntity,
      errorMsg: errorMsg ?? '',
      ceWiseReportFilterEntity: ceWiseReportFilterEntity ?? this.ceWiseReportFilterEntity,
      ceWiseReportDataEntity: ceWiseReportDataEntity ?? this.ceWiseReportDataEntity,
    );
  }
}
