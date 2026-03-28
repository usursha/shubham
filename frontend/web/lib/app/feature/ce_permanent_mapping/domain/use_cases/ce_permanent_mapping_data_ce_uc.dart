import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_data_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/repositories/ce_permanent_mapping_repo.dart';

class CePermanentMappingDataUc extends UseCase<Either<Failure, CePermanentMappingDataEntity>, UseCaseRequestModel> {
  CePermanentMappingRepo cePermanentMappingRepo;
  CePermanentMappingDataUc({required this.cePermanentMappingRepo});

  @override
  Future<Either<Failure, CePermanentMappingDataEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = cePermanentMappingRepo.getMappingData(useCaseRequestModel: params);
    return response;
  }
}
