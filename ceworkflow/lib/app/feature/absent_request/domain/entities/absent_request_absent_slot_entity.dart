import 'package:ceworkflow/app/feature/absent_request/data/models/absent_request_absent_slot_response_model.dart';
import 'package:equatable/equatable.dart';

class AbsentRequestAbsentSlotEntity extends Equatable {
  final List<AbsentRequestAbsentSlotResponseModel> absentSlotList;

  const AbsentRequestAbsentSlotEntity({required this.absentSlotList});

  @override
  List<Object?> get props => [absentSlotList];
}
