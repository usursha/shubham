import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_tickets_list_entity.dart';

abstract class IndexOfTicketsRepo {
  Future<Either<Failure, IndexOfTicketsListEntity>> getTicketDetailsData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, IndexOfTicketsSearchSuggestionEntity>> getSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
