part of 'index_of_atm_charts_bloc.dart';

sealed class IndexOfAtmChartsEvent extends Equatable {
  const IndexOfAtmChartsEvent();

  @override
  List<Object?> get props => [];
}

/// IOA = Index Of ATM
class GetIOAMTDUptimeChartEvent extends IndexOfAtmChartsEvent {
  const GetIOAMTDUptimeChartEvent();
}

class OnUptimeBankSelectEvent extends IndexOfAtmChartsEvent {
  final CmWiseBankList selected;
  const OnUptimeBankSelectEvent(this.selected);
}

/// IOA = Index Of ATM
class GetIOAMachinesChartEvent extends IndexOfAtmChartsEvent {
  const GetIOAMachinesChartEvent();
}

/// IOA = Index Of ATM
class GetIOATicketRaisedChartEvent extends IndexOfAtmChartsEvent {
  const GetIOATicketRaisedChartEvent();
}

/// IOA = Index Of ATM
class GetIOATargetMTDChartEvent extends IndexOfAtmChartsEvent {
  const GetIOATargetMTDChartEvent();
}

/// IOA = Index Of ATM
class GetIOACeCountEvent extends IndexOfAtmChartsEvent {
  const GetIOACeCountEvent();
}

class IOADownloadExcelFileEvent extends IndexOfAtmChartsEvent {
  const IOADownloadExcelFileEvent();
}

class IOADownloadCsvFileEvent extends IndexOfAtmChartsEvent {
  const IOADownloadCsvFileEvent();
}

class IOAFlatIconButtonStatusEvent extends IndexOfAtmChartsEvent {
  final bool? isFlatIcon;
  const IOAFlatIconButtonStatusEvent({required this.isFlatIcon});
}
