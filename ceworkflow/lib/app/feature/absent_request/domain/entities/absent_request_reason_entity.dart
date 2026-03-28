import 'package:ceworkflow/app/feature/absent_request/data/models/absent_request_reason_response_model.dart';
import 'package:equatable/equatable.dart';

class AbsentRequestReasonEntity extends Equatable {
  final List<AbsentRequestReasonResponseModel> reasonList;

  const AbsentRequestReasonEntity({required this.reasonList});

  @override
  List<Object?> get props => [reasonList];
}
