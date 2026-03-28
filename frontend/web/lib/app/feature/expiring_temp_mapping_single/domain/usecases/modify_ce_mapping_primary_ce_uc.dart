import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/repository/temp_mapping_repository.dart';

class ModifyCeMappingPrimaryCeUc extends UseCase<Either<Failure, ModifyCeMappingPrimaryCeEntity>, UseCaseRequestModel> {
  ModifyCeMappingPrimaryCeUc({required this.tempMappingRepository});
  TempMappingRepository tempMappingRepository;

  @override
  Future<Either<Failure, ModifyCeMappingPrimaryCeEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = tempMappingRepository.getPrimaryData(useCaseRequestModel: params);
    return response;
  }
}
