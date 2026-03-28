import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/data_sources/ce_permanent_mapping_rds.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_data_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_exited_list_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_filter_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_secondary_ce_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_submit_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/repositories/ce_permanent_mapping_repo.dart';

class CePermanentMappingRepoImpl extends CePermanentMappingRepo {
  CePermanentMappingDataSource cePermanentMappingDataSource;

  CePermanentMappingRepoImpl({required this.cePermanentMappingDataSource});

  @override
  Future<Either<Failure, CePermanentMappingExitedListEntity>> getExitedCeList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await cePermanentMappingDataSource.getExitedCeList(useCaseRequestModel: useCaseRequestModel);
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

  @override
  Future<Either<Failure, CePermanentMappingPrimaryCeEntity>> getPrimaryCeDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await cePermanentMappingDataSource.getPrimaryCeDetails(useCaseRequestModel: useCaseRequestModel);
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

  @override
  Future<Either<Failure, CePermanentMappingSecondaryCeEntity>> getSecondaryCeList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await cePermanentMappingDataSource.getSecondaryCeList(useCaseRequestModel: useCaseRequestModel);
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

  @override
  Future<Either<Failure, CePermanentMappingDataEntity>> getMappingData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await cePermanentMappingDataSource.getMappingData(useCaseRequestModel: useCaseRequestModel);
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

  @override
  Future<Either<Failure, CePermanentMappingFilterEntity>> getFilterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await cePermanentMappingDataSource.getFilterData(useCaseRequestModel: useCaseRequestModel);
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

  @override
  Future<Either<Failure, CePermanentMappingSubmitEntity>> submitMapping({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await cePermanentMappingDataSource.submitMapping(useCaseRequestModel: useCaseRequestModel);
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
