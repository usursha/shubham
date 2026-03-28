import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_absent_slot_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/repository/absent_request_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

class AbsentRequestAbsentSlotUseCase extends UseCase<Either<Failure, AbsentRequestAbsentSlotEntity>, UseCaseRequestModel> {
  AbsentRequestRepository absentRequestRepository;
  AbsentRequestAbsentSlotUseCase({required this.absentRequestRepository});

  @override
  Future<Either<Failure, AbsentRequestAbsentSlotEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = absentRequestRepository.getAbsentSlotData(
      useCaseRequestModel: params,
    );
    return response;
  }
}
