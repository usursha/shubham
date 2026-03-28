import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/repository/ce_mapping_repository.dart';

class CeListLoadUseCase
    extends UseCase<Either<Failure, CeListEntity>, UseCaseRequestModel> {
  CeMappingRepository ceMappingRepository;
  CeListLoadUseCase({required this.ceMappingRepository});

  @override
  Future<Either<Failure, CeListEntity>> call({
    required UseCaseRequestModel params,
  }) {
    print("ceList Use Case");
    var response = ceMappingRepository.ceListDataLoad(
      useCaseRequestModel: params,
    );
    return response;
  }

  Future<Either<Failure, AtmListEntity>> loadAtms({
    required UseCaseRequestModel params,
  }) {
    var response = ceMappingRepository.atmListDataLoad(
      useCaseRequestModel: params,
    );
    return response;
  }

  Future<Either<Failure, SubmitCeMappingEntity>> submitMapping({
    required UseCaseRequestModel params,
  }) {
    var response = ceMappingRepository.submitCeMappingData(
      useCaseRequestModel: params,
    );
    return response;
  }
}
