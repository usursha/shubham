part of 'atm_details_status_chart_bloc.dart';

sealed class AtmDetailsStatusChartEvent extends Equatable {
  const AtmDetailsStatusChartEvent();
  @override
  List<Object?> get props => [];
}

/// AD = ATM Details
class GetADMTDUptimeChartEvent extends AtmDetailsStatusChartEvent {
  final String atmId;
  const GetADMTDUptimeChartEvent(this.atmId);
}

class OnUptimeBankSelectEvent extends AtmDetailsStatusChartEvent {
  final CmWiseBankList selected;
  const OnUptimeBankSelectEvent(this.selected);
}

/// AD = ATM Details
class GetADTicketRaisedChartEvent extends AtmDetailsStatusChartEvent {
  final String atmId;
  const GetADTicketRaisedChartEvent(this.atmId);
}

/// AD = ATM Details
class GetStatusAndDownTimeEvent extends AtmDetailsStatusChartEvent {
  final String atmId;
  const GetStatusAndDownTimeEvent(this.atmId);
}
