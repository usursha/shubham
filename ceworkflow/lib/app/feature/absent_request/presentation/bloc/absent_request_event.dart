import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';

class AbsentRequestEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AbsentRequestReasonEvent extends AbsentRequestEvent {
  AbsentRequestReasonEvent();
}

class AbsentRequestLeaveTypeEvent extends AbsentRequestEvent {
  AbsentRequestLeaveTypeEvent();
}

class AbsentRequestAbsentSlotEvent extends AbsentRequestEvent {
  AbsentRequestAbsentSlotEvent();
}

class UserNotAvailableToggleEvent extends AbsentRequestEvent {
  UserNotAvailableToggleEvent();
}

class SubmitEnableCheckEvent extends AbsentRequestEvent {
  SubmitEnableCheckEvent();
}

class AbsentRequestLeaveTypeDropdownEvent extends AbsentRequestEvent {
  final DropdownModel leaveType;
  AbsentRequestLeaveTypeDropdownEvent({required this.leaveType});
}

class AbsentRequestReasonDropdownEvent extends AbsentRequestEvent {
  final DropdownModel reason;
  AbsentRequestReasonDropdownEvent({required this.reason});
}

class AbsentRequestAbsentSlotDropdownEvent extends AbsentRequestEvent {
  final DropdownModel absentSlot;
  AbsentRequestAbsentSlotDropdownEvent({required this.absentSlot});
}

class AbsentRequestSubmitLeaveEvent extends AbsentRequestEvent {
  final String remark;
  final String startTime;
  final String endTime;
  final BuildContext context;
  AbsentRequestSubmitLeaveEvent({required this.remark, required this.startTime, required this.endTime, required this.context});
}

class AbsentRequestTimeRangeEvent extends AbsentRequestEvent {
  final DateTime startTime;
  final DateTime endTime;
  AbsentRequestTimeRangeEvent({required this.startTime, required this.endTime});
}
