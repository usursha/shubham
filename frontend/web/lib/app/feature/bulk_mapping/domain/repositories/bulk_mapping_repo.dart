import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bm_filter_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bulk_ce_user_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/exited_ce_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/un_mapped_atm_model.dart';

abstract class BulkMappingRepo {
  Future<Either<Failure, List<BulkCeUserDetailsModel>>> getAllCeUserList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, List<UnMappedAtmModel>>> getAllUnMappedAtmList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, List<UnMappedAtmModel>>> getAtmWithDistanceList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, String>> bulkAssignAtm({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, List<ExitedCeDetailsModel>>> getExitedCeDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, BmFilterModel>> getFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
