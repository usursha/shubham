import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:monitoring/features/login/data/data_source/login_data_source.dart';
import 'package:monitoring/features/login/data/model/logout_model.dart';
import 'package:monitoring/features/login/domain/entity/login_entity.dart';
import 'package:monitoring/features/login/domain/repo/login_repository.dart';

class LoginRepoImpl extends LoginRepository {
  LoginDataSource loginDataSource;

  LoginRepoImpl({required this.loginDataSource});

  @override
  Future<Either<Failure, BulkUploadEntity>> userLogin({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await loginDataSource.onLogin(
        useCaseRequestModel: useCaseRequestModel,
      );
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(
              response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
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
  Future<Either<Failure, LogoutModel>> onLogout(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await loginDataSource.onLogout(
        useCaseRequestModel: useCaseRequestModel,
      );
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(
              response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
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
