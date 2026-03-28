import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bulk_ce_user_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/repositories/bulk_mapping_repo.dart';

class BMAllCeUserListUc extends UseCase<Either<Failure, List<BulkCeUserDetailsModel>>, UseCaseRequestModel> {
  BulkMappingRepo bulkMappingRepo;
  BMAllCeUserListUc({required this.bulkMappingRepo});

  @override
  Future<Either<Failure, List<BulkCeUserDetailsModel>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = bulkMappingRepo.getAllCeUserList(useCaseRequestModel: params);
    return response;
  }
}
