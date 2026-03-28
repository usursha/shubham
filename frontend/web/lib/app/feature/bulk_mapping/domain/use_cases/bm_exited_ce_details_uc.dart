import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bulk_ce_user_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/exited_ce_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/repositories/bulk_mapping_repo.dart';

class BMExitedCeDetailsListUc extends UseCase<Either<Failure, List<ExitedCeDetailsModel>>, UseCaseRequestModel> {
  BulkMappingRepo bulkMappingRepo;
  BMExitedCeDetailsListUc({required this.bulkMappingRepo});

  @override
  Future<Either<Failure, List<ExitedCeDetailsModel>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = bulkMappingRepo.getExitedCeDetails(useCaseRequestModel: params);
    return response;
  }
}
