part of 'down_tickets_report_bloc.dart';

enum ReportType { excel, csv }

@freezed
sealed class DownTicketsReportState with _$DownTicketsReportState {
  const factory DownTicketsReportState({
    @Default(DownTicketFiltersSelection())
    DownTicketFiltersSelection downTicketFiltersSelection,
    @Default(DownTicketsFilter()) DownTicketsFilter filters,
    @Default(BlocStatus.initial) BlocStatus filterStatus,
    @Default(BlocStatus.initial) BlocStatus reportStatus,
    @Default([]) List<DownTicketReport> reports,
    @Default(null) int? totalReportCount,
    @Default(false) bool isAdvanceSearchEnabled,
    @Default(BlocStatus.initial) BlocStatus searchStatus,
    @Default([]) List<String> searchList,
    @Default(BlocStatus.initial) BlocStatus exportStatus,
    @Default(null) String? exportFile,
    @Default(ReportType.excel) ReportType reportType,
  }) = _DownTicketsReportState;
}
