import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/machines_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/ticket_reaised_enity.dart';

import '../../../dashbboard/domain/entitys/dashboard_entity.dart';

abstract class CeDetailsRepository {

  Future<Either<Failure, DashboardEntity>> mtdUptimeData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, MachinesEntity>> machinesData();

}