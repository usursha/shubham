import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/machines_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/ticket_reaised_enity.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';
import '../entitys/cm_synopsis_entity.dart';
import '../entitys/dashboard_entity.dart';

abstract class DashBoardRepository {
  Future<Either<Failure, DashboardEntity>> mtdUptimeData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, MachinesEntity>> machinesData();

  Future<Either<Failure, TicketRaisedEntity>> ticketRaised();

  Future<Either<Failure, CmSynopsisEntity>> cmSynopsisData();

  Future<Either<Failure, IOATargetMtdModel>> getTargetMtdChart({required UseCaseRequestModel useCaseRequestModel});
}
