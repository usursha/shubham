part of 'atm_wise_report_bloc.dart';

sealed class AtmWiseReportEvent extends Equatable {
  const AtmWiseReportEvent();
  @override
  List<Object?> get props => [];
}

class LoadATMWiseFilterDataEvent extends AtmWiseReportEvent {
  const LoadATMWiseFilterDataEvent();
}

class GenerateATMWiseReport extends AtmWiseReportEvent {
  final BuildContext context;
  final int pageNumber;
  final String searchTerms;
  const GenerateATMWiseReport({required this.context, required this.pageNumber, required this.searchTerms});
}

class GetBulkDataATMWiseReport extends AtmWiseReportEvent {
  final BuildContext context;
  final String format;
  const GetBulkDataATMWiseReport({required this.context, required this.format});
}

class ResetATMWiseReportFormEvent extends AtmWiseReportEvent {
  const ResetATMWiseReportFormEvent();
}

// class LoadATMWiseReportSearchDateEvent extends AtmWiseReportEvent {
//   const LoadATMWiseReportSearchDateEvent();
// }

class AdvanceSearchATMWiseClickEvent extends AtmWiseReportEvent {
  const AdvanceSearchATMWiseClickEvent();
}

class PerPageChangeATMWiseEvent extends AtmWiseReportEvent {
  final int perPage;
  final BuildContext context;
  final int pageNumber;
  final String searchTerms;
  const PerPageChangeATMWiseEvent({required this.perPage, required this.context, required this.pageNumber, required this.searchTerms});
}

class LoadATMWiseSearchDataReport extends AtmWiseReportEvent {
  final int pageNumber;
  final String searchTerms;
  const LoadATMWiseSearchDataReport({required this.pageNumber, required this.searchTerms});
}

class AtmWiseDownloadExcelFileEvent extends AtmWiseReportEvent {
  const AtmWiseDownloadExcelFileEvent();
}

class AtmWiseDownloadCsvFileEvent extends AtmWiseReportEvent {
  const AtmWiseDownloadCsvFileEvent();
}

class AtmWiseFlatIconButtonStatusEvent extends AtmWiseReportEvent {
  final bool? isFlatIcon;
  const AtmWiseFlatIconButtonStatusEvent({required this.isFlatIcon});
}
