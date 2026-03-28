import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_details/domain/repository/atm_details_repository.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';

class GetADMTDUptimeChartUC extends UseCase<Either<Failure, CmWiseBankList>, UseCaseRequestModel> {
  AtmDetailsRepository atmDetailsRepo;
  GetADMTDUptimeChartUC({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, CmWiseBankList>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmDetailsRepo.getMTDUptimeChart(
      useCaseRequestModel: params,
    );
    return response;
  }
}
