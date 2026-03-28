part of 'ce_wise_report_bloc.dart';

sealed class CeWiseReportEvent extends Equatable {
  const CeWiseReportEvent();

  @override
  List<Object?> get props => [];
}

class LoadFilterDataEvent extends CeWiseReportEvent {
  const LoadFilterDataEvent();
}

class GenerateCeWiseReport extends CeWiseReportEvent {
  final BuildContext context;
  final int pageNumber;
  final String searchTerms;
  const GenerateCeWiseReport({required this.context, required this.pageNumber, required this.searchTerms});
}

class ExportCeWiseReport extends CeWiseReportEvent {
  final BuildContext context;
  final String format;
  const ExportCeWiseReport({required this.context, required this.format});
}

class ResetCeWiseReportFormEvent extends CeWiseReportEvent {
  const ResetCeWiseReportFormEvent();
}

class LoadCeWiseReportSearchDateEvent extends CeWiseReportEvent {
  const LoadCeWiseReportSearchDateEvent();
}

class AdvanceSearchClickEvent extends CeWiseReportEvent {
  const AdvanceSearchClickEvent();
}

class PerPageChangeEvent extends CeWiseReportEvent {
  final int perPage;
  final BuildContext context;
  final int pageNumber;
  final String searchTerms;
  const PerPageChangeEvent({required this.perPage, required this.context, required this.pageNumber, required this.searchTerms});
}

class LoadSearchDataReport extends CeWiseReportEvent {
  final int pageNumber;
  final String searchTerms;
  const LoadSearchDataReport({required this.pageNumber, required this.searchTerms});
}

class DownloadCeWiseReportEvent extends CeWiseReportEvent {
  final BuildContext context;
  final int pageNumber;
  final String searchTerms;
  const DownloadCeWiseReportEvent({required this.context,required this.pageNumber, required this.searchTerms});
}
