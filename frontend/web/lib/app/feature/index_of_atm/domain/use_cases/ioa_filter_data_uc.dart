import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_filter_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';

class IOAFilterDataUC extends UseCase<Either<Failure, IndexOfAtmFilterModel>, UseCaseRequestModel> {
  IndexOfAtmRepo indexOfAtmRepo;
  IOAFilterDataUC({required this.indexOfAtmRepo});

  @override
  Future<Either<Failure, IndexOfAtmFilterModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = indexOfAtmRepo.getFilterData();
    return response;
  }
}
