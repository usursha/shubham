import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/flagged_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/recent_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/ticket_details_tab_entity.dart';

abstract class TicketDetailsTabRepository {
  Future<Either<Failure, TicketDetailsTabEntity>> getNTicketHistory({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, RecentTicketEntity>> getRecentTickets({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, FlaggedTicketEntity>> updateFlagged({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
