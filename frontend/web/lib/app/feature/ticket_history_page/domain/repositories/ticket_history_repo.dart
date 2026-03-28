import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/entities/ticket_history_entity.dart';

abstract class TicketHistoryRepo {
  Future<Either<Failure, TicketHistoryEntity>> getTicketList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, IndexOfTicketsSearchSuggestionEntity>> getSearchList({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
