import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/data_source/ticket_details_tab_data_source.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/flagged_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/recent_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/ticket_details_tab_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/repository/ticket_details_tab_repository.dart';

class TicketDetailsTabRepositoryImpl extends TicketDetailsTabRepository {
  TicketDetailsTabDataSource ticketDetailsTabDataSource;

  TicketDetailsTabRepositoryImpl({required this.ticketDetailsTabDataSource});

  @override
  Future<Either<Failure, TicketDetailsTabEntity>> getNTicketHistory({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await ticketDetailsTabDataSource.getNTicketHistory(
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
  Future<Either<Failure, RecentTicketEntity>> getRecentTickets({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await ticketDetailsTabDataSource.getRecentTickets(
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
  Future<Either<Failure, FlaggedTicketEntity>> updateFlagged({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await ticketDetailsTabDataSource.updateFlagged(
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
