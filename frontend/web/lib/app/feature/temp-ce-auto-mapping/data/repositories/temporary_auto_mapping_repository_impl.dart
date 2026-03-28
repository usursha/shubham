import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/data/datasources/temporary_auto_mapping_data_source.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_atm.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_ce.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_filters.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_on_leave_ce.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/repositories/temporary_auto_mapping_repository.dart';

class TemporaryAutoMappingRepositoryImpl implements TemporaryAutoMappingRepository {
  final TemporaryAutoMappingDataSource _autoMappingDataSource;

  TemporaryAutoMappingRepositoryImpl({required TemporaryAutoMappingDataSource autoMappingDataSource})
      : _autoMappingDataSource = autoMappingDataSource;

  @override
  Future<Either<Failure, List<TemporaryAutoMappingATM>>> getATMsForTemporaryCEAutoMapping({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _autoMappingDataSource.getATMsForTemporaryCEAutoMapping(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, List<TemporaryAutoMappingCE>>> getCEsForTemporaryCEAutoMapping({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _autoMappingDataSource.getCEsForTemporaryCEAutoMapping(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, TemporaryAutoMappingFilters>> getFiltersForTemporaryCEAutoMapping({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _autoMappingDataSource.getFiltersForTemporaryCEAutoMapping(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, TemporaryAutoMappingOnLeaveCE>> getOnLeaveCEDetailsForTemporaryCEAutoMapping(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _autoMappingDataSource.getOnLeaveCEDetailsForTemporaryCEAutoMapping(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, String>> submitCEsForTemporaryCEAutoMapping({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _autoMappingDataSource.submitCEsForTemporaryCEAutoMapping(useCaseRequestModel: useCaseRequestModel);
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
