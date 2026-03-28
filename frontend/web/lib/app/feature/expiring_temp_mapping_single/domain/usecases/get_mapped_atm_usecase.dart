import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/atm_mapped_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/repository/temp_mapping_repository.dart';

class GetMappedAtmUsecase
    extends UseCase<Either<Failure, AtmMappedEntity>, UseCaseRequestModel> {
  GetMappedAtmUsecase({required this.tempMappingRepository});
  TempMappingRepository tempMappingRepository;

  @override
  Future<Either<Failure, AtmMappedEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = tempMappingRepository.getMappedAtms(
      useCaseRequestModel: params,
    );
    return response;
  }
}