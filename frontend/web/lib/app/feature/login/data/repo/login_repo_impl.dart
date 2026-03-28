import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:ops360/app/feature/login/data/data_source/login_data_source.dart';
import 'package:ops360/app/feature/login/domain/entity/login_entity.dart';
import 'package:ops360/app/feature/login/domain/repo/login_repository.dart';

class LoginRepoImpl extends LoginRepository {
  LoginDataSource loginDataSource;

  LoginRepoImpl({required this.loginDataSource});

  @override
  Future<Either<Failure, BulkUploadEntity>> userLogin({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await loginDataSource.getLogin(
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
