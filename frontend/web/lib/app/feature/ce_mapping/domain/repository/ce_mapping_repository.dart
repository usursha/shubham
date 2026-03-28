import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';

abstract class CeMappingRepository {
  Future<Either<Failure, CeListEntity>> ceListDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, AtmListEntity>> atmListDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, SubmitCeMappingEntity>> submitCeMappingData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
