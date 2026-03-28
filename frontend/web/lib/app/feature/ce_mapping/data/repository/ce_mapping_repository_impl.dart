import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/data_source/ce_mapping_data_source.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/repository/ce_mapping_repository.dart';

class CeMappingRepositoryImpl extends CeMappingRepository {
  CeMappingDataSource ceMappingDataSource;

  CeMappingRepositoryImpl({required this.ceMappingDataSource});

  @override
  Future<Either<Failure, CeListEntity>> ceListDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await ceMappingDataSource.getCeList(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, AtmListEntity>> atmListDataLoad(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ceMappingDataSource.getAtmList(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, SubmitCeMappingEntity>> submitCeMappingData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ceMappingDataSource.submitCeMapping(
        useCaseRequestModel: useCaseRequestModel,
      );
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
}
