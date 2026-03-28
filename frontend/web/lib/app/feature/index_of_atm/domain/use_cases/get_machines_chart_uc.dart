import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/machines_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';

class GetMachinesChartUC extends UseCase<Either<Failure, MachinesModel>, UseCaseRequestModel> {
  IndexOfAtmRepo indexOfAtmRepo;
  GetMachinesChartUC({required this.indexOfAtmRepo});

  @override
  Future<Either<Failure, MachinesModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = indexOfAtmRepo.getMachinesChart();
    return response;
  }
}
