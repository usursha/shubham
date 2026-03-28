import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_submit_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/repositories/ce_permanent_mapping_repo.dart';

class CePermanentMappingSubmitUc extends UseCase<Either<Failure, CePermanentMappingSubmitEntity>, UseCaseRequestModel> {
  CePermanentMappingRepo cePermanentMappingRepo;
  CePermanentMappingSubmitUc({required this.cePermanentMappingRepo});

  @override
  Future<Either<Failure, CePermanentMappingSubmitEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = cePermanentMappingRepo.submitMapping(useCaseRequestModel: params);
    return response;
  }
}
