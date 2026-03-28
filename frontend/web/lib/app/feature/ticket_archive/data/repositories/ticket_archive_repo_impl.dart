import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ticket_archive/data/data_sources/ticket_archive_rds.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_download_entity.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_entity.dart';
import 'package:ops360/app/feature/ticket_archive/domain/repositories/ticket_archive_repo.dart';

class TicketArchiveRepoImpl extends TicketArchiveRepo {
  TicketArchiveDataSource ticketArchiveDataSource;

  TicketArchiveRepoImpl({required this.ticketArchiveDataSource});

  @override
  Future<Either<Failure, TicketArchiveEntity>> getTicketList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketArchiveDataSource.getDropdownData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, TicketArchiveDownloadEntity>> filterData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      print("Download Repo");
      var response = await ticketArchiveDataSource.downloadData(
          useCaseRequestModel: useCaseRequestModel);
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
