import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/cm_synopsis_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/machines_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/mtd_uptime_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/ticket_reaised_enity.dart';
import 'package:ops360/app/feature/dashbboard/domain/repositorys/dashboard_repository.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';

import '../../domain/entitys/dashboard_entity.dart';
import '../data_sources/dashboard_datasource.dart';

class DashBoardRepoImpl extends DashBoardRepository {
  DashBoardDatasource dashBoardDatasource;

  DashBoardRepoImpl({required this.dashBoardDatasource});
  @override
  Future<Either<Failure, MachinesEntity>> machinesData() async {
    try {
      var response = await dashBoardDatasource.getMachines();
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
        );
      }
    } on ServerException {
      return const Left(
        ServerFailure('An error has occurred'),
      );
    } on SocketException {
      return const Left(
        ConnectionFailure('Failed to connect to the network'),
      );
    }
  }

  @override
  Future<Either<Failure, DashboardEntity>> mtdUptimeData({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await dashBoardDatasource.getMtdUptimeData(useCaseRequestModel: useCaseRequestModel);
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
        );
      }
    } on ServerException {
      return const Left(
        ServerFailure('An error has occurred'),
      );
    } on SocketException {
      return const Left(
        ConnectionFailure('Failed to connect to the network'),
      );
    }
  }

  @override
  Future<Either<Failure, TicketRaisedEntity>> ticketRaised() async {
    try {
      var response = await dashBoardDatasource.getTicketRaisedData();
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
        );
      }
    } on ServerException {
      return const Left(
        ServerFailure('An error has occurred'),
      );
    } on SocketException {
      return const Left(
        ConnectionFailure('Failed to connect to the network'),
      );
    }
  }

  @override
  Future<Either<Failure, CmSynopsisEntity>> cmSynopsisData() async {
    try {
      var response = await dashBoardDatasource.getCmSynopsis();
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
        );
      }
    } on ServerException {
      return const Left(
        ServerFailure('An error has occurred'),
      );
    } on SocketException {
      return const Left(
        ConnectionFailure('Failed to connect to the network'),
      );
    }
  }

  @override
  Future<Either<Failure, IOATargetMtdModel>> getTargetMtdChart(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await dashBoardDatasource.getTargetMtdChart(useCaseRequestModel: useCaseRequestModel);
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
        );
      }
    } on ServerException {
      return const Left(
        ServerFailure('An error has occurred'),
      );
    } on SocketException {
      return const Left(
        ConnectionFailure('Failed to connect to the network'),
      );
    }
  }
}
