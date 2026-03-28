import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_absent_slot_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_leave_type_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_reason_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_submit_leave_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class AbsentRequestRepository {
  Future<Either<Failure, AbsentRequestReasonEntity>> getReasonData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, AbsentRequestLeaveTypeEntity>> getLeaveTypeData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, AbsentRequestAbsentSlotEntity>> getAbsentSlotData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, AbsentRequestSubmitLeaveEntity>> submitLeave({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
