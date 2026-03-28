part of 'ce_details_chart_bloc.dart';

class CEDetailsChartState extends StateWrapper {
  final BlocStatus txnSummaryStatus;
  final BlocStatus bankWiseMTDUptimeStatus;
  final BlocStatus machineDownUpCountStatus;

  final CEATMTransactionSummary? ceatmTransactionSummary;
  final CeMtdUptime? ceMtdUptime;
  final CEUpDownCount? ceUpDownCount;
  final CeWiseBankItem? selectedBank;
  final String? userId;

  const CEDetailsChartState({
    this.txnSummaryStatus = BlocStatus.initial,
    this.bankWiseMTDUptimeStatus = BlocStatus.initial,
    this.machineDownUpCountStatus = BlocStatus.initial,
    this.ceatmTransactionSummary,
    this.ceMtdUptime,
    this.ceUpDownCount,
    this.selectedBank,
    super.status = BlocStatus.initial,
    super.errorMsg,
    this.userId,
  });

  CEDetailsChartState copyWith({
    BlocStatus? txnSummaryStatus,
    BlocStatus? bankWiseMTDUptimeStatus,
    BlocStatus? machineDownUpCountStatus,
    CEATMTransactionSummary? ceatmTransactionSummary,
    CeMtdUptime? ceMtdUptime,
    CEUpDownCount? ceUpDownCount,
    BlocStatus? status,
    String? errorMsg,
    CeWiseBankItem? selectedBank,
    String? userId,
  }) {
    return CEDetailsChartState(
      txnSummaryStatus: txnSummaryStatus ?? this.txnSummaryStatus,
      bankWiseMTDUptimeStatus: bankWiseMTDUptimeStatus ?? this.bankWiseMTDUptimeStatus,
      machineDownUpCountStatus: machineDownUpCountStatus ?? this.machineDownUpCountStatus,
      ceatmTransactionSummary: ceatmTransactionSummary ?? this.ceatmTransactionSummary,
      ceMtdUptime: ceMtdUptime ?? this.ceMtdUptime,
      ceUpDownCount: ceUpDownCount ?? this.ceUpDownCount,
      status: status ?? super.status,
      errorMsg: errorMsg ?? super.errorMsg,
      selectedBank: selectedBank ?? this.selectedBank,
      userId: userId ?? this.userId,
    );
  }

  @override
  List<Object?> get props => [
        txnSummaryStatus,
        bankWiseMTDUptimeStatus,
        machineDownUpCountStatus,
        ceatmTransactionSummary,
        ceMtdUptime,
        ceUpDownCount,
        selectedBank,
        userId,
      ];
}
