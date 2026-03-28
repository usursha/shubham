import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/cm_synopsis_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/dashboard_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/machines_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/ticket_reaised_enity.dart';
import 'package:ops360/app/feature/dashbboard/domain/repositorys/dashboard_repository.dart';

class MtdUptimeUseCase extends UseCase<Either<Failure, DashboardEntity>, UseCaseRequestModel> {
  DashBoardRepository dashboardBoardRepository;
  MtdUptimeUseCase({required this.dashboardBoardRepository});

  @override
  Future<Either<Failure, DashboardEntity>> call({required UseCaseRequestModel params}) {
    var response = dashboardBoardRepository.mtdUptimeData(useCaseRequestModel: params);
    return response;
  }
}

class MachinesDataUseCase extends UseCase<Either<Failure, MachinesEntity>, UseCaseRequestModel> {
  DashBoardRepository dashboardBoardRepository;

  MachinesDataUseCase({required this.dashboardBoardRepository});

  @override
  Future<Either<Failure, MachinesEntity>> call({required UseCaseRequestModel params}) {
    var response = dashboardBoardRepository.machinesData();
    return response;
  }

}