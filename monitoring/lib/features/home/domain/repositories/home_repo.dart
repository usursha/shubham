import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:monitoring/features/home/data/data_sources/home_rds.dart';
import 'package:monitoring/features/home/data/models/api_response_model.dart';
import 'package:monitoring/features/home/data/models/controller_model.dart';
import 'package:monitoring/features/home/data/models/db_sync_model.dart';
import 'package:monitoring/features/home/data/models/loginDetails.dart';
import 'package:monitoring/features/home/data/models/login_history_model.dart';

abstract class HomeRepository {
  Future<Either<Failure, DbSyncModel>> getDbSyncDetails();
  Future<Either<Failure, List<ControllerModel>>> getAllApiList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, List<ControllerModel>>> getControllerList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, List<ApiModel>>> getControllerDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, LoginDetails>> getLoginDetails();
  Future<Either<Failure, List<LoginHistory>>> getLoginHistory({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class HomeRepoImpl extends HomeRepository {
  HomeDataSource homeDataSource;

  HomeRepoImpl({required this.homeDataSource});

  @override
  Future<Either<Failure, DbSyncModel>> getDbSyncDetails() async {
    try {
      var response = await homeDataSource.getDbSyncDetails();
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
  Future<Either<Failure, List<ControllerModel>>> getAllApiList({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await homeDataSource.getAllApiList(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, List<ApiModel>>> getControllerDetails({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await homeDataSource.getControllerDetails(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, List<ControllerModel>>> getControllerList({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await homeDataSource.getControllerList(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, LoginDetails>> getLoginDetails() async {
    try {
      var response = await homeDataSource.getLoginDetails();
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
  Future<Either<Failure, List<LoginHistory>>> getLoginHistory({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await homeDataSource.getLoginHistory(useCaseRequestModel: useCaseRequestModel);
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
