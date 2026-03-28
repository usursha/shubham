import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_data_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_exited_list_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_filter_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_secondary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_submit_entity.dart';

abstract class CePermanentMappingRepo {
  Future<Either<Failure, CePermanentMappingExitedListEntity>> getExitedCeList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CePermanentMappingPrimaryCeEntity>> getPrimaryCeDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CePermanentMappingSecondaryCeEntity>> getSecondaryCeList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CePermanentMappingDataEntity>> getMappingData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CePermanentMappingFilterEntity>> getFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CePermanentMappingSubmitEntity>> submitMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
