import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_ticket_report.dart';
import 'package:ops360/app/feature/down_tickets_report/data/datasources/down_tickets_report_data_source.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_tickets_report_filter.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/repositories/down_tickets_report_repository.dart';

class DownTicketReportsRepositoryImpl implements DownTicketsReportRepository {
  final DownTicketsReportDataSource _dataSource;

  DownTicketReportsRepositoryImpl(
      {required DownTicketsReportDataSource dataSource})
      : _dataSource = dataSource;

  @override
  Future<Either<Failure, DownTicketsFilter>> getDownTicketsFilters(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _dataSource.getDownTicketsFilters(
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
  Future<Either<Failure, DownTicketReportResponse>> getDownReports(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _dataSource.getDownReports(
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
  Future<Either<Failure, String>> exportDownTicketsReport(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _dataSource.exportDownTicketsReport(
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
  Future<Either<Failure, List<String>>> getDownTicketsSearchData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _dataSource.getDownTicketsSearchData(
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
