import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

import '../entities/ce_details_entity.dart';
import '../entities/ce_mapping_details_entity.dart';
import '../entities/ce_temp_mapping_filter_entity.dart';
import '../entities/date_range_entity.dart';
import '../entities/secondary_ce_details_entity.dart';

abstract class ManualAssignedCeMappingRepository {

  Future<Either<Failure, CeMappingDetailsEntity>> ceMappingDetailsData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, DateRangeEntity>> dateRangeMappedAtmData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, SecondaryCeDetailsEntity>> secondaryCeData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CeTempMappingFilterEntity>> getFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CeTempDetailsEntity>> ceDetailsData({
    required UseCaseRequestModel useCaseRequestModel,
  });

}

