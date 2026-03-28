part of 'ce_details_chart_bloc.dart';

sealed class CEDetailsChartEvent extends Equatable {
  const CEDetailsChartEvent();
  @override
  List<Object?> get props => [];
}

class SetUserId extends CEDetailsChartEvent {
  final String userId;
  const SetUserId(this.userId);
}

class GetCEATMTransactionSummary extends CEDetailsChartEvent {
  const GetCEATMTransactionSummary();
}

class GetCeMtdUptime extends CEDetailsChartEvent {
  const GetCeMtdUptime();
}

class GetCEUpDownCount extends CEDetailsChartEvent {
  const GetCEUpDownCount();
}

class SelectBank extends CEDetailsChartEvent {
  final CeWiseBankItem bank;
  const SelectBank(this.bank);
}
