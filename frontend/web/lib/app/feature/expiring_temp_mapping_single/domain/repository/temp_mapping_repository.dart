import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/active_leave_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/atm_mapped_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/filter_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_data_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_secondary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/reset_mapping_reasons_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/upcomming_leave_entity.dart';

abstract class TempMappingRepository {
  Future<Either<Failure, UpcomingLeaveEntity>> getUpcommingLeaves({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, ActiveLeaveEntity>> getActiveLeaves({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, AtmMappedEntity>> getMappedAtms({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, FilterEntity>> getFilters({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, bool>> resetMpping({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, bool>> extendMapping({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, ResetMappingReasonsEntity>> resetMappingReasons({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, ModifyCeMappingDataEntity>> getAtmData({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, ModifyCeMappingPrimaryCeEntity>> getPrimaryData({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, ModifyCeMappingSecondaryCeEntity>> getSecondaryData({required UseCaseRequestModel useCaseRequestModel});
}
