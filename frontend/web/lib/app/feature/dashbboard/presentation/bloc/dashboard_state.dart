import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/cm_synopsis_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/dashboard_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/machines_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/mtd_uptime_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/ticket_reaised_enity.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';

class DashboardState extends StateWrapper {
  final BlocStatus? mtdUptimeStatus;
  final BlocStatus? machinesStatus;
  final BlocStatus? ticketRaisedStatus;
  final BlocStatus? cmSynopsisStatus;
  final BlocStatus? ceNameStatus;
  final BlocStatus? targetMtdStatus;
  final IOATargetMtdModel? targetMtdModel;

  final MachinesEntity? machinesEntity;
  final DashboardEntity? mtdUptimeEntity;
  final TicketRaisedEntity? ticketRaisedEntity;
  final CmSynopsisEntity? cmSynopsisEntity;
  final String? selectedMtdUptimeValue;
  final double? sliderValue;
  final String? ceName;
  final bool? isTop;
  final String? lastUpdatedAt;

  const DashboardState(
      {this.mtdUptimeStatus = BlocStatus.initial,
      this.machinesStatus = BlocStatus.initial,
      this.ticketRaisedStatus = BlocStatus.initial,
      this.cmSynopsisStatus = BlocStatus.initial,
      this.ceNameStatus = BlocStatus.initial,
      this.targetMtdStatus = BlocStatus.initial,
      this.targetMtdModel,
      this.ceName,
      this.isTop = true,
      this.machinesEntity,
      this.mtdUptimeEntity,
      this.ticketRaisedEntity,
      this.cmSynopsisEntity,
      this.sliderValue,
      this.lastUpdatedAt,
      this.selectedMtdUptimeValue = "All Banks",
      super.errorMsg = ""});

  @override
  List<Object?> get props => [
        mtdUptimeStatus,
        machinesStatus,
        ticketRaisedStatus,
        ceNameStatus,
        targetMtdStatus,
        targetMtdModel,
        ceName,
        machinesEntity,
        ticketRaisedEntity,
        mtdUptimeEntity,
        cmSynopsisEntity,
        selectedMtdUptimeValue,
        isTop,
        lastUpdatedAt,
        sliderValue,
        errorMsg
      ];

  DashboardState copyWith(
      {BlocStatus? mtdUptimeStatus,
      BlocStatus? machinesStatus,
      BlocStatus? ticketRaisedStatus,
      BlocStatus? cmSynopsisStatus,
      BlocStatus? ceNameStatus,
      BlocStatus? targetMtdStatus,
      IOATargetMtdModel? targetMtdModel,
      String? ceName,
      MachinesEntity? machinesEntity,
      DashboardEntity? mtdUptimeEntity,
      TicketRaisedEntity? ticketRaisedEntity,
      CmSynopsisEntity? cmSynopsisEntity,
      String? selectedMtdUptimeValue,
      double? sliderValue,
      bool? isTop,
      String? lastUpdatedAt,
      String? errorMsg}) {
    return DashboardState(
        mtdUptimeStatus: mtdUptimeStatus ?? this.mtdUptimeStatus,
        machinesStatus: machinesStatus ?? this.machinesStatus,
        ticketRaisedStatus: ticketRaisedStatus ?? this.ticketRaisedStatus,
        targetMtdStatus: targetMtdStatus ?? this.targetMtdStatus,
        targetMtdModel: targetMtdModel ?? this.targetMtdModel,
        cmSynopsisStatus: cmSynopsisStatus ?? this.cmSynopsisStatus,
        mtdUptimeEntity: mtdUptimeEntity ?? this.mtdUptimeEntity,
        ticketRaisedEntity: ticketRaisedEntity ?? this.ticketRaisedEntity,
        machinesEntity: machinesEntity ?? this.machinesEntity,
        cmSynopsisEntity: cmSynopsisEntity ?? this.cmSynopsisEntity,
        sliderValue: sliderValue ?? this.sliderValue,
        selectedMtdUptimeValue: selectedMtdUptimeValue ?? this.selectedMtdUptimeValue,
        ceName: ceName ?? this.ceName,
        ceNameStatus: ceNameStatus ?? this.ceNameStatus,
        lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
        isTop: isTop ?? this.isTop);
  }
}
