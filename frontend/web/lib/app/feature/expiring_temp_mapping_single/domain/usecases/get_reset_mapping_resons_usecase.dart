import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/reset_mapping_reasons_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/repository/temp_mapping_repository.dart';

class GetResetMappingResonsUsecase extends UseCase<Either<Failure, ResetMappingReasonsEntity>, UseCaseRequestModel> {
  GetResetMappingResonsUsecase({required this.tempMappingRepository});
  TempMappingRepository tempMappingRepository;

  @override
  Future<Either<Failure, ResetMappingReasonsEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = tempMappingRepository.resetMappingReasons(
      useCaseRequestModel: params,
    );
    return response;
  }
}
