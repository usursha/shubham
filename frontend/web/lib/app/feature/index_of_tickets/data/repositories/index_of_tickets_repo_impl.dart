import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_tickets/data/data_sources/index_of_tickets_rds.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_tickets_list_entity.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/repositories/index_of_tickets_repo.dart';

class IndexOfTicketsRepoImpl extends IndexOfTicketsRepo {
  IndexOfTicketsDataSource indexOfTicketsDataSource;

  IndexOfTicketsRepoImpl({required this.indexOfTicketsDataSource});

  @override
  Future<Either<Failure, IndexOfTicketsListEntity>> getTicketDetailsData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await indexOfTicketsDataSource.getTicketList(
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
  Future<Either<Failure, IndexOfTicketsSearchSuggestionEntity>> getSearchData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await indexOfTicketsDataSource.getSearchData(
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
