  import 'dart:io';

import 'package:ceworkflow/app/feature/guidelines/data/data_source/guidelines_data_source.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/repository/guidelines_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

class GuidelinesRepositoryImpl extends GuidelinesRepository {
  GuidelinesDataSource guidelinesDataSource;

  GuidelinesRepositoryImpl({required this.guidelinesDataSource});

  @override
  Future<Either<Failure, GuidelinesEntity>> guidelinesDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await guidelinesDataSource.getGuidelinesData(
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