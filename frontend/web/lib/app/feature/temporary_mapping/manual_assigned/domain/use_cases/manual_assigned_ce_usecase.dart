import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

import '../entities/ce_details_entity.dart';
import '../entities/ce_mapping_details_entity.dart';
import '../entities/ce_temp_mapping_filter_entity.dart';
import '../entities/date_range_entity.dart';
import '../entities/secondary_ce_details_entity.dart';
import '../repository/manual_assigned_ce_mapping_repository.dart';

class CeMappingManualDetailsUseCase extends UseCase<Either<Failure, CeMappingDetailsEntity>, UseCaseRequestModel> {
  ManualAssignedCeMappingRepository manualAssignedCeMappingRepository;

  CeMappingManualDetailsUseCase({required this.manualAssignedCeMappingRepository});

  @override
  Future<Either<Failure, CeMappingDetailsEntity>> call({required UseCaseRequestModel params}) {
    var response = manualAssignedCeMappingRepository.ceMappingDetailsData(useCaseRequestModel: params);
    return response;
  }
}

class DateRangeDataUseCase extends UseCase<Either<Failure, DateRangeEntity>, UseCaseRequestModel> {
  ManualAssignedCeMappingRepository manualAssignedCeMappingRepository;

  DateRangeDataUseCase({required this.manualAssignedCeMappingRepository});

  @override
  Future<Either<Failure, DateRangeEntity>> call({required UseCaseRequestModel params}) {
    var response = manualAssignedCeMappingRepository.dateRangeMappedAtmData(useCaseRequestModel: params);
    return response;
  }
}

class SecondaryCeDataUseCase extends UseCase<Either<Failure, SecondaryCeDetailsEntity>, UseCaseRequestModel> {
  ManualAssignedCeMappingRepository manualAssignedCeMappingRepository;

  SecondaryCeDataUseCase({required this.manualAssignedCeMappingRepository});

  @override
  Future<Either<Failure, SecondaryCeDetailsEntity>> call({required UseCaseRequestModel params}) {
    var response = manualAssignedCeMappingRepository.secondaryCeData(useCaseRequestModel: params);
    return response;
  }
}

class CeTempMappingFilterUc extends UseCase<Either<Failure, CeTempMappingFilterEntity>, UseCaseRequestModel> {
  ManualAssignedCeMappingRepository manualAssignedCeMappingRepository;
  CeTempMappingFilterUc({required this.manualAssignedCeMappingRepository});

  @override
  Future<Either<Failure, CeTempMappingFilterEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = manualAssignedCeMappingRepository.getFilterData(useCaseRequestModel: params);
    return response;
  }
}


class CeTempDetailsUc extends UseCase<Either<Failure, CeTempDetailsEntity>, UseCaseRequestModel> {
  ManualAssignedCeMappingRepository manualAssignedCeMappingRepository;
  CeTempDetailsUc({required this.manualAssignedCeMappingRepository});

  @override
  Future<Either<Failure, CeTempDetailsEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = manualAssignedCeMappingRepository.ceDetailsData(useCaseRequestModel: params);
    return response;
  }
}
