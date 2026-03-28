import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/repository/ce_mapping_repository.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/flagged_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/recent_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/ticket_details_tab_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/repository/ticket_details_tab_repository.dart';

class TicketDetailsTabUseCase extends UseCase<
    Either<Failure, TicketDetailsTabEntity>, UseCaseRequestModel> {
  TicketDetailsTabRepository ticketDetailsTabRepository;
  TicketDetailsTabUseCase({required this.ticketDetailsTabRepository});

  @override
  Future<Either<Failure, TicketDetailsTabEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = ticketDetailsTabRepository.getNTicketHistory(
      useCaseRequestModel: params,
    );
    return response;
  }

  Future<Either<Failure, RecentTicketEntity>> loadRecentTickets({
    required UseCaseRequestModel params,
  }) {
    var response = ticketDetailsTabRepository.getRecentTickets(
      useCaseRequestModel: params,
    );
    return response;
  }

  Future<Either<Failure, FlaggedTicketEntity>> updateFlagged({
    required UseCaseRequestModel params,
  }) {
    var response = ticketDetailsTabRepository.updateFlagged(
      useCaseRequestModel: params,
    );
    return response;
  }
}
