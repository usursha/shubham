part of 'down_tickets_report_bloc.dart';

@freezed
class DownTicketsReportEvent with _$DownTicketsReportEvent {
  const factory DownTicketsReportEvent.getFilters() = _GetFilters;
  const factory DownTicketsReportEvent.getReports() = _GetReports;
const factory DownTicketsReportEvent.updateFilterSelection(
  DownTicketFiltersSelection selections, {
  @Default(true) bool callEvent,
}) = _UpdateFilterSelection;

  const factory DownTicketsReportEvent.resetFilters() = _ResetFilters;
  const factory DownTicketsReportEvent.resetPagination() = _ResetPagination;
  const factory DownTicketsReportEvent.toggleAdvanceSearch(bool value) =
      _ToggleAdvanceSearch;

  const factory DownTicketsReportEvent.searchData() = _SearchData;
  const factory DownTicketsReportEvent.exportReport(ReportType reportFormat) =
      _ExportReport;   
}
