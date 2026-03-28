import 'dart:io';
import 'package:ceworkflow/app/feature/auth_screen/data/data_source/auth_screen_data_source.dart';
import 'package:ceworkflow/app/feature/auth_screen/domain/entities/app_config_entity.dart';
import 'package:ceworkflow/app/feature/auth_screen/domain/repository/auth_screen_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

class AuthScreenRepositoryImpl extends AuthScreenRepository {
  AuthScreenDataSource authScreenDataSource;

  AuthScreenRepositoryImpl({required this.authScreenDataSource});

  @override
  Future<Either<Failure, AppConfigEntity>> appConfigDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await authScreenDataSource.getAppConfigData(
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