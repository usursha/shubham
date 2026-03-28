import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_downtime_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class TicketDetailsDownTimeUc extends UseCase<
    Either<Failure, TicketDetailsDowntimeEntity>, UseCaseRequestModel> {
  TicketDetailsRepo ticketDetailsRepo;
  TicketDetailsDownTimeUc({required this.ticketDetailsRepo});

  @override
  Future<Either<Failure, TicketDetailsDowntimeEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        ticketDetailsRepo.getDowntimeData(useCaseRequestModel: params);
    return response;
  }
}
