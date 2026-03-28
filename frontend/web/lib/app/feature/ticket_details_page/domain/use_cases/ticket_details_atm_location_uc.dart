import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/mtd_uptime_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class TicketDetailsAtmLocationUc
    extends UseCase<Either<Failure, MtdUptimeEntity>, UseCaseRequestModel> {
  TicketDetailsRepo ticketDetailsRepo;
  TicketDetailsAtmLocationUc({required this.ticketDetailsRepo});

  @override
  Future<Either<Failure, MtdUptimeEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        ticketDetailsRepo.getMtdUptimeData(useCaseRequestModel: params);
    return response;
  }
}
