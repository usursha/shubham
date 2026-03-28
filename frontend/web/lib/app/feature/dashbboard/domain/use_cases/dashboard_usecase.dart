import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/cm_synopsis_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/dashboard_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/machines_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/ticket_reaised_enity.dart';
import 'package:ops360/app/feature/dashbboard/domain/repositorys/dashboard_repository.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';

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


class TicketRaisedUseCase extends UseCase<Either<Failure, TicketRaisedEntity>, UseCaseRequestModel> {
  DashBoardRepository dashboardBoardRepository;
  TicketRaisedUseCase({required this.dashboardBoardRepository});

  @override
  Future<Either<Failure, TicketRaisedEntity>> call({required UseCaseRequestModel params}) {
    var response = dashboardBoardRepository.ticketRaised();
    return response;
  }
}


class CmSynopsisUseCase extends UseCase<Either<Failure, CmSynopsisEntity>, UseCaseRequestModel> {
  DashBoardRepository dashboardBoardRepository;
  CmSynopsisUseCase({required this.dashboardBoardRepository});

  @override
  Future<Either<Failure, CmSynopsisEntity>> call({required UseCaseRequestModel params}) {
    var response = dashboardBoardRepository.cmSynopsisData();
    return response;
  }
}

class GetDashboardTargetMTDChartUC
    extends UseCase<Either<Failure, IOATargetMtdModel>, UseCaseRequestModel> {
  DashBoardRepository dashboardBoardRepository;
  GetDashboardTargetMTDChartUC({required this.dashboardBoardRepository});

  @override
  Future<Either<Failure, IOATargetMtdModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
    dashboardBoardRepository.getTargetMtdChart(useCaseRequestModel: params);
    return response;
  }
}

