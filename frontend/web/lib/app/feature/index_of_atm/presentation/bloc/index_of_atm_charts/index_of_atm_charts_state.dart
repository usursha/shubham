part of 'index_of_atm_charts_bloc.dart';

class IndexOfAtmChartsState extends StateWrapper {
  final BlocStatus machineStatus;
  final BlocStatus mtdUptimeStatus;
  final BlocStatus ticketRaisedStatus;
  final BlocStatus targetMtdStatus;
  final BlocStatus ceCountStatus;
  final BlocStatus downloadCsvFileStatus;
  final BlocStatus downloadExcelFileStatus;
  final bool isFloatIcon;

  final MachinesModel? machines;
  final MtdUptimeModel? mtdUptime;
  final List<TicketRaisedModel> ticketRaisedList;
  final IOATargetMtdModel? targetMtdModel;
  final String selectedBank;
  final CmWiseBankList? selectedBankModel;
  final CeCountModel? cmCountModel;

  const IndexOfAtmChartsState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.machineStatus = BlocStatus.initial,
    this.mtdUptimeStatus = BlocStatus.initial,
    this.ticketRaisedStatus = BlocStatus.initial,
    this.targetMtdStatus = BlocStatus.initial,
    this.ceCountStatus = BlocStatus.initial,
    this.downloadCsvFileStatus = BlocStatus.initial,
    this.downloadExcelFileStatus = BlocStatus.initial,
    this.isFloatIcon = true,
    this.machines,
    this.mtdUptime,
    this.ticketRaisedList = const [],
    this.targetMtdModel,
    this.selectedBank = '',
    this.selectedBankModel,
    this.cmCountModel,
  });

  @override
  List<Object?> get props => [
        status,
        errorMsg,
        machineStatus,
        mtdUptimeStatus,
        ticketRaisedStatus,
    targetMtdStatus,
        downloadExcelFileStatus,
        downloadCsvFileStatus,
        isFloatIcon,
        machines,
        mtdUptime,
        ticketRaisedList,
        targetMtdModel,
        selectedBank,
        selectedBankModel,
        cmCountModel,
      ];

  IndexOfAtmChartsState copyWith({
    BlocStatus? status,
    BlocStatus? machineStatus,
    BlocStatus? mtdUptimeStatus,
    BlocStatus? ticketRaisedStatus,
    BlocStatus? targetMtdStatus,
    BlocStatus? downloadExcelFileStatus,
    BlocStatus? downloadCsvFileStatus,
    BlocStatus? ceCountStatus,
    bool? isFloatIcon,
    String? errorMsg,
    MachinesModel? machines,
    MtdUptimeModel? mtdUptime,
    List<TicketRaisedModel>? ticketRaisedList,
    IOATargetMtdModel? targetMtdModel,
    String? selectedBank,
    CmWiseBankList? selectedBankModel,
    CeCountModel? cmCountModel,
  }) {
    return IndexOfAtmChartsState(
      status: status ?? super.status,
      machineStatus: machineStatus ?? this.machineStatus,
      mtdUptimeStatus: mtdUptimeStatus ?? this.mtdUptimeStatus,
      ticketRaisedStatus: ticketRaisedStatus ?? this.ticketRaisedStatus,
      targetMtdStatus: targetMtdStatus ?? this.targetMtdStatus,
      ceCountStatus: ceCountStatus ?? this.ceCountStatus,
      downloadExcelFileStatus: downloadExcelFileStatus ?? this.downloadExcelFileStatus,
      downloadCsvFileStatus: downloadCsvFileStatus ?? this.downloadCsvFileStatus,
      isFloatIcon: isFloatIcon ?? this.isFloatIcon,
      errorMsg: errorMsg ?? '',
      machines: machines ?? this.machines,
      mtdUptime: mtdUptime ?? this.mtdUptime,
      ticketRaisedList: ticketRaisedList ?? this.ticketRaisedList,
      targetMtdModel: targetMtdModel ?? this.targetMtdModel,
      selectedBank: selectedBank ?? this.selectedBank,
      selectedBankModel: selectedBankModel ?? this.selectedBankModel,
      cmCountModel: cmCountModel ?? this.cmCountModel,
    );
  }
}
