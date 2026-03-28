import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/language/data/datasources/language_data_source.dart';
import 'package:ops360/app/feature/language/domain/entities/language.dart';
import 'package:ops360/app/feature/language/domain/repositories/language_repository.dart';

class LanguageRepositoryImpl extends LanguageRepository {
  final LanguageDataSource _dataSource;

  LanguageRepositoryImpl(this._dataSource);
  @override
  Future<Either<Failure, List<Language>>> getLanguages(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _dataSource.getLanguages(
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
  Future<Either<Failure, Map<String, dynamic>>> getTranslations(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _dataSource.getTranslations(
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
