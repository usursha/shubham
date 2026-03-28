import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

import '../entities/ce_mapping_details_entity.dart';

import '../repository/ce_temp_mapping_repository.dart';

class CeMappingDetailsDataUseCase extends UseCase<Either<Failure, CeMappingDetailsEntity>, UseCaseRequestModel> {
  CeTempMappingRepository manualAssignedCeMappingRepository;

  CeMappingDetailsDataUseCase({required this.manualAssignedCeMappingRepository});

  @override
  Future<Either<Failure, CeMappingDetailsEntity>> call({required UseCaseRequestModel params}) {
    var response = manualAssignedCeMappingRepository.ceMappingDetailsData(useCaseRequestModel: params);
    return response;
  }
}

