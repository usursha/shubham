import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ce_count_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';

class GetCeCountUC extends UseCase<Either<Failure, CeCountModel>, UseCaseRequestModel> {
  IndexOfAtmRepo indexOfAtmRepo;
  GetCeCountUC({required this.indexOfAtmRepo});

  @override
  Future<Either<Failure, CeCountModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = indexOfAtmRepo.getCeCount();
    return response;
  }
}
