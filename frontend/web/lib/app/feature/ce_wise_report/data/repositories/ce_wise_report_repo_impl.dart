import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_wise_report/data/data_sources/ce_wise_report_rds.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_data_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_date_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_download_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_filter_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_search_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/repositories/ce_wise_report_repo.dart';

class CeWiseReportRepoImpl extends CeWiseReportRepo {
  CeWiseReportDataSource ticketWiseDataSource;

  CeWiseReportRepoImpl({required this.ticketWiseDataSource});

  @override
  Future<Either<Failure, CeWiseReportDataEntity>> getReportData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketWiseDataSource.getReportData(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CeWiseReportSearchEntity>> getSearchData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketWiseDataSource.getSearchData(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, String>> getExportData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketWiseDataSource.getExportData(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CeWiseReportFilterEntity>> filterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      print("Download Repo");
      var response = await ticketWiseDataSource.filterData(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CeWiseReportDateEntity>> getReportDate({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketWiseDataSource.getReportDate(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CeWiseReportDownloadEntity>> downloadData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketWiseDataSource.downloadData(useCaseRequestModel: useCaseRequestModel);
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
