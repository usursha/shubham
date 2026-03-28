import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_remark_history_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class TicketRemarkHistoryUc extends UseCase<
    Either<Failure, TicketRemarkHistoryEntity>, UseCaseRequestModel> {
  TicketDetailsRepo ticketDetailsRepo;
  TicketRemarkHistoryUc({required this.ticketDetailsRepo});

  @override
  Future<Either<Failure, TicketRemarkHistoryEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        ticketDetailsRepo.getRemarkHistoryData(useCaseRequestModel: params);
    return response;
  }
}
