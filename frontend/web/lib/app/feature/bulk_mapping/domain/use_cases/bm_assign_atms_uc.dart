import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/repositories/bulk_mapping_repo.dart';

class BMAssignAtmsUc extends UseCase<Either<Failure, String>, UseCaseRequestModel> {
  BulkMappingRepo bulkMappingRepo;
  BMAssignAtmsUc({required this.bulkMappingRepo});

  @override
  Future<Either<Failure, String>> call({
    required UseCaseRequestModel params,
  }) {
    var response = bulkMappingRepo.bulkAssignAtm(useCaseRequestModel: params);
    return response;
  }
}
