part of 'atm_details_status_chart_bloc.dart';

class AtmDetailsStatusChartState extends StateWrapper {
  final BlocStatus mtdUptimeStatus;
  final BlocStatus ticketRaisedStatus;
  final BlocStatus statusDownTimeStatus;
  final CmWiseBankList? mtdUptime;
  final List<TicketRaisedModel> ticketRaisedList;
  final StatusAndDownTimeModel? statusAndDownTimeModel;
  final String selectedBank;
  final CmWiseBankList? selectedBankModel;

  const AtmDetailsStatusChartState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.mtdUptimeStatus = BlocStatus.initial,
    this.ticketRaisedStatus = BlocStatus.initial,
    this.statusDownTimeStatus = BlocStatus.initial,
    this.mtdUptime,
    this.ticketRaisedList = const [],
    this.selectedBank = '',
    this.selectedBankModel,
    this.statusAndDownTimeModel,
  });

  @override
  List<Object?> get props => [
        status,
        errorMsg,
        mtdUptimeStatus,
        ticketRaisedStatus,
        statusDownTimeStatus,
        mtdUptime,
        ticketRaisedList,
        selectedBank,
        selectedBankModel,
        statusAndDownTimeModel
      ];

  AtmDetailsStatusChartState copyWith({
    BlocStatus? status,
    BlocStatus? mtdUptimeStatus,
    BlocStatus? ticketRaisedStatus,
    BlocStatus? statusDownTimeStatus,
    String? errorMsg,
    CmWiseBankList? mtdUptime,
    List<TicketRaisedModel>? ticketRaisedList,
    String? selectedBank,
    CmWiseBankList? selectedBankModel,
    StatusAndDownTimeModel? statusAndDownTimeModel,
  }) {
    return AtmDetailsStatusChartState(
      status: status ?? super.status,
      mtdUptimeStatus: mtdUptimeStatus ?? this.mtdUptimeStatus,
      ticketRaisedStatus: ticketRaisedStatus ?? this.ticketRaisedStatus,
      statusDownTimeStatus: statusDownTimeStatus ?? this.statusDownTimeStatus,
      errorMsg: errorMsg ?? '',
      mtdUptime: mtdUptime ?? this.mtdUptime,
      ticketRaisedList: ticketRaisedList ?? this.ticketRaisedList,
      selectedBank: selectedBank ?? this.selectedBank,
      selectedBankModel: selectedBankModel ?? this.selectedBankModel,
      statusAndDownTimeModel: statusAndDownTimeModel ?? this.statusAndDownTimeModel,
    );
  }
}
