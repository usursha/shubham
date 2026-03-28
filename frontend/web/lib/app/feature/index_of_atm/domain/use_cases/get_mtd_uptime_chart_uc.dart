import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';

class GetMTDUptimeChartUC extends UseCase<Either<Failure, MtdUptimeModel>, UseCaseRequestModel> {
  IndexOfAtmRepo indexOfAtmRepo;
  GetMTDUptimeChartUC({required this.indexOfAtmRepo});

  @override
  Future<Either<Failure, MtdUptimeModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = indexOfAtmRepo.getMTDUptimeChart();
    return response;
  }
}
