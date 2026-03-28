import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';

class GetTargetMTDChartUC
    extends UseCase<Either<Failure, IOATargetMtdModel>, UseCaseRequestModel> {
  IndexOfAtmRepo indexOfAtmRepo;
  GetTargetMTDChartUC({required this.indexOfAtmRepo});

  @override
  Future<Either<Failure, IOATargetMtdModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        indexOfAtmRepo.getTargetMtdChart(useCaseRequestModel: params);
    return response;
  }
}
