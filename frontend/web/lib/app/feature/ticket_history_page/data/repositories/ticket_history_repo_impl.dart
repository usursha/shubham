import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/ticket_history_page/data/data_sources/ticket_history_rds.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/entities/ticket_history_entity.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/repositories/ticket_history_repo.dart';

class TicketHistoryRepoImpl extends TicketHistoryRepo {
  TicketHistoryDataSource ticketHistoryDataSource;

  TicketHistoryRepoImpl({required this.ticketHistoryDataSource});

  @override
  Future<Either<Failure, TicketHistoryEntity>> getTicketList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketHistoryDataSource.getTicketList(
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
  Future<Either<Failure, IndexOfTicketsSearchSuggestionEntity>> getSearchList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketHistoryDataSource.getSearchList(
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
