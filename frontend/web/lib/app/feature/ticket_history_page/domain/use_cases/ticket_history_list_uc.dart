import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/entities/ticket_history_entity.dart';
import 'package:ops360/app/feature/ticket_history_page/domain/repositories/ticket_history_repo.dart';

class TicketHistoryListUc
    extends UseCase<Either<Failure, TicketHistoryEntity>, UseCaseRequestModel> {
  TicketHistoryRepo ticketHistoryRepo;
  TicketHistoryListUc({required this.ticketHistoryRepo});

  @override
  Future<Either<Failure, TicketHistoryEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = ticketHistoryRepo.getTicketList(useCaseRequestModel: params);
    return response;
  }
}
