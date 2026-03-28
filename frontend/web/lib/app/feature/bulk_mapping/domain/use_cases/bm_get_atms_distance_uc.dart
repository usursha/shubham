import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/un_mapped_atm_model.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/repositories/bulk_mapping_repo.dart';

class BMGetAtmsDistanceUc extends UseCase<Either<Failure, List<UnMappedAtmModel>>, UseCaseRequestModel> {
  BulkMappingRepo bulkMappingRepo;
  BMGetAtmsDistanceUc({required this.bulkMappingRepo});

  @override
  Future<Either<Failure, List<UnMappedAtmModel>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = bulkMappingRepo.getAtmWithDistanceList(useCaseRequestModel: params);
    return response;
  }
}
