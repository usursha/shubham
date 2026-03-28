import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';

import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';

import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/ce_mapping_details_entity.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/ce_temp_mapping_filter_entity.dart';

import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/date_range_entity.dart';

import 'package:ops360/app/feature/temporary_mapping/manual_assigned/domain/entities/secondary_ce_details_entity.dart';

import '../../domain/entities/ce_details_entity.dart';
import '../../domain/repository/manual_assigned_ce_mapping_repository.dart';
import '../data_source/manual_assigned_ce_data_source.dart';

class ManualAssignedCeMappingRepoImpl extends ManualAssignedCeMappingRepository {
  ManualAssignedCeDataSource manualAssignedCeDataSource;

  ManualAssignedCeMappingRepoImpl({required this.manualAssignedCeDataSource});

  @override
  Future<Either<Failure, CeTempDetailsEntity>> ceDetailsData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await manualAssignedCeDataSource.getCeDetails(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, DateRangeEntity>> dateRangeMappedAtmData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await manualAssignedCeDataSource.getDateRangeMappedAtm(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, SecondaryCeDetailsEntity>> secondaryCeData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await manualAssignedCeDataSource.getSecondaryCeData(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CeTempMappingFilterEntity>> getFilterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await manualAssignedCeDataSource.getFilterData(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CeMappingDetailsEntity>> ceMappingDetailsData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await manualAssignedCeDataSource.getCeMappingDetails(useCaseRequestModel: useCaseRequestModel);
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