import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_absent_slot_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_leave_type_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_reason_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_submit_leave_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';

class AbsentRequestState extends Equatable {
  final BlocStatus reasonStatus;
  final BlocStatus leaveTypeStatus;
  final BlocStatus absentSlotStatus;
  final BlocStatus submitLeaveStatus;
  final String errorMsg;
  final String displayTime;
  final DateTime? selectedStartTime;
  final DateTime? selectedEndTime;
  final AbsentRequestReasonEntity? absentRequestReasonEntity;
  final AbsentRequestLeaveTypeEntity? absentRequestLeaveTypeEntity;
  final AbsentRequestAbsentSlotEntity? absentRequestAbsentSlotEntity;
  final AbsentRequestSubmitLeaveEntity? absentRequestSubmitLeaveEntity;
  final bool notAvailable;
  final bool submitButtonEnable;
  final DropdownModel? selectedReason;
  final DropdownModel? selectedLeaveType;
  final DropdownModel? selectedAbsentSlot;

  const AbsentRequestState(
      {this.reasonStatus = BlocStatus.initial,
      this.leaveTypeStatus = BlocStatus.initial,
      this.absentSlotStatus = BlocStatus.initial,
      this.submitLeaveStatus = BlocStatus.initial,
      this.errorMsg = '',
      this.displayTime = '',
      this.selectedStartTime,
      this.selectedEndTime,
      this.absentRequestReasonEntity,
      this.absentRequestSubmitLeaveEntity,
      this.notAvailable = false,
      this.submitButtonEnable = false,
      this.selectedReason,
      this.selectedLeaveType,
      this.selectedAbsentSlot,
      this.absentRequestLeaveTypeEntity,
      this.absentRequestAbsentSlotEntity});

  @override
  List<Object?> get props => [
        reasonStatus,
        absentRequestReasonEntity,
        errorMsg,
        notAvailable,
        submitButtonEnable,
        absentRequestSubmitLeaveEntity,
        selectedReason,
        leaveTypeStatus,
        absentSlotStatus,
        submitLeaveStatus,
        selectedLeaveType,
        selectedAbsentSlot,
        displayTime,
        selectedStartTime,
        selectedEndTime
      ];

  AbsentRequestState copyWith(
      {BlocStatus? reasonStatus,
      BlocStatus? leaveTypeStatus,
      BlocStatus? absentSlotStatus,
      BlocStatus? submitLeaveStatus,
      String? errorMsg,
      AbsentRequestReasonEntity? absentRequestReasonEntity,
      AbsentRequestSubmitLeaveEntity? absentRequestSubmitLeaveEntity,
      bool? notAvailable,
      bool? submitButtonEnable,
      String? displayTime,
      DateTime? selectedStartTime,
      DateTime? selectedEndTime,
      DropdownModel? selectedReason,
      DropdownModel? selectedLeaveType,
      DropdownModel? selectedAbsentSlot,
      AbsentRequestLeaveTypeEntity? absentRequestLeaveTypeEntity,
      AbsentRequestAbsentSlotEntity? absentRequestAbsentSlotEntity}) {
    return AbsentRequestState(
      reasonStatus: reasonStatus ?? this.reasonStatus,
      leaveTypeStatus: leaveTypeStatus ?? this.leaveTypeStatus,
      absentSlotStatus: absentSlotStatus ?? this.absentSlotStatus,
      submitLeaveStatus: submitLeaveStatus ?? this.submitLeaveStatus,
      displayTime: displayTime ?? this.displayTime,
      selectedStartTime: selectedStartTime ?? this.selectedStartTime,
      selectedEndTime: selectedEndTime ?? this.selectedEndTime,
      absentRequestSubmitLeaveEntity: absentRequestSubmitLeaveEntity ?? this.absentRequestSubmitLeaveEntity,
      absentRequestReasonEntity: absentRequestReasonEntity ?? this.absentRequestReasonEntity,
      absentRequestLeaveTypeEntity: absentRequestLeaveTypeEntity ?? this.absentRequestLeaveTypeEntity,
      absentRequestAbsentSlotEntity: absentRequestAbsentSlotEntity ?? this.absentRequestAbsentSlotEntity,
      errorMsg: errorMsg ?? this.errorMsg,
      notAvailable: notAvailable ?? this.notAvailable,
      submitButtonEnable: submitButtonEnable ?? this.submitButtonEnable,
      selectedReason: selectedReason ?? this.selectedReason,
      selectedLeaveType: selectedLeaveType ?? this.selectedLeaveType,
      selectedAbsentSlot: selectedAbsentSlot ?? this.selectedAbsentSlot,
    );
  }
}
