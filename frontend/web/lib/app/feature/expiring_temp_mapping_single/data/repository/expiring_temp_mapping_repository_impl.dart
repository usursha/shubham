import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/source/temp_mapping_resource.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/active_leave_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/atm_mapped_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/filter_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_data_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_primary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/modify_ce_mapping_secondary_ce_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/reset_mapping_reasons_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/upcomming_leave_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/repository/temp_mapping_repository.dart';

class ExpiringTempMappingRepositoryImpl implements TempMappingRepository {
  final TempMappingResource tempMappingResource;

  ExpiringTempMappingRepositoryImpl({required this.tempMappingResource});

  @override
  Future<Either<Failure, UpcomingLeaveEntity>> getUpcommingLeaves({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await tempMappingResource.getUpcommingLeaves(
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
  Future<Either<Failure, ActiveLeaveEntity>> getActiveLeaves({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.getActiveLeaves(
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
  Future<Either<Failure, FilterEntity>> getFilters({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.getFilters(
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
  Future<Either<Failure, AtmMappedEntity>> getMappedAtms({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.getMappedAtms(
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
  Future<Either<Failure, bool>> resetMpping({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.resetMappings(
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
  Future<Either<Failure, bool>> extendMapping({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.extendMappings(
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
  Future<Either<Failure, ResetMappingReasonsEntity>> resetMappingReasons({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.getReasons(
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
  Future<Either<Failure, ModifyCeMappingDataEntity>> getAtmData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.getAtmData(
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
  Future<Either<Failure, ModifyCeMappingPrimaryCeEntity>> getPrimaryData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.getPrimaryData(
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
  Future<Either<Failure, ModifyCeMappingSecondaryCeEntity>> getSecondaryData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await tempMappingResource.getSecondaryData(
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
