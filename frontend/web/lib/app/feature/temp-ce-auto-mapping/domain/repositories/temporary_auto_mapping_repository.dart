import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import '../entities/temporary_auto_mapping_on_leave_ce.dart';
import '../entities/temporary_auto_mapping_filters.dart';
import '../entities/temporary_auto_mapping_atm.dart';
import '../entities/temporary_auto_mapping_ce.dart';

abstract class TemporaryAutoMappingRepository {
  Future<Either<Failure, TemporaryAutoMappingOnLeaveCE>> getOnLeaveCEDetailsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, TemporaryAutoMappingFilters>> getFiltersForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, List<TemporaryAutoMappingATM>>> getATMsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, List<TemporaryAutoMappingCE>>> getCEsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, String>> submitCEsForTemporaryCEAutoMapping({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
