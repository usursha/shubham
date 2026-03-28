import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_leave_type_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/repository/absent_request_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

class AbsentRequestLeaveTypeUseCase extends UseCase<Either<Failure, AbsentRequestLeaveTypeEntity>, UseCaseRequestModel> {
  AbsentRequestRepository absentRequestRepository;
  AbsentRequestLeaveTypeUseCase({required this.absentRequestRepository});

  @override
  Future<Either<Failure, AbsentRequestLeaveTypeEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = absentRequestRepository.getLeaveTypeData(
      useCaseRequestModel: params,
    );
    return response;
  }
}
