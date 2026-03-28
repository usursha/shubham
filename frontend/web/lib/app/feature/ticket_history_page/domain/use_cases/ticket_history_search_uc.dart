import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_ticket_search_suggestion_entity.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/repositories/ticket_history_repo.dart';

class TicketHistorySearchUc extends UseCase<
    Either<Failure, IndexOfTicketsSearchSuggestionEntity>,
    UseCaseRequestModel> {
  TicketHistoryRepo ticketHistoryRepo;
  TicketHistorySearchUc({required this.ticketHistoryRepo});

  @override
  Future<Either<Failure, IndexOfTicketsSearchSuggestionEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = ticketHistoryRepo.getSearchList(useCaseRequestModel: params);
    return response;
  }
}
