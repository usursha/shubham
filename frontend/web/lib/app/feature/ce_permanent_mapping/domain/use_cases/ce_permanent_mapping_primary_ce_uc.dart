import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/repositories/ce_permanent_mapping_repo.dart';

class CePermanentMappingPrimaryCeUc extends UseCase<Either<Failure, CePermanentMappingPrimaryCeEntity>, UseCaseRequestModel> {
  CePermanentMappingRepo cePermanentMappingRepo;
  CePermanentMappingPrimaryCeUc({required this.cePermanentMappingRepo});

  @override
  Future<Either<Failure, CePermanentMappingPrimaryCeEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = cePermanentMappingRepo.getPrimaryCeDetails(useCaseRequestModel: params);
    return response;
  }
}
