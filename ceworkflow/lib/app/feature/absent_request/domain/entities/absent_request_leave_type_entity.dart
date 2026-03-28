import 'package:ceworkflow/app/feature/absent_request/data/models/absent_request_leave_type_response_model.dart';
import 'package:equatable/equatable.dart';

class AbsentRequestLeaveTypeEntity extends Equatable {
  final List<AbsentRequestLeaveTypeResponseModel> leaveTypeList;

  const AbsentRequestLeaveTypeEntity({required this.leaveTypeList});

  @override
  List<Object?> get props => [leaveTypeList];
}
