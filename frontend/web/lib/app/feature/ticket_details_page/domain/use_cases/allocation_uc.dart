import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_allocation_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class AllocationUc extends UseCase<
    Either<Failure, TicketDetailsAllocationEntity>, UseCaseRequestModel> {
  TicketDetailsRepo ticketDetailsRepo;
  AllocationUc({required this.ticketDetailsRepo});

  @override
  Future<Either<Failure, TicketDetailsAllocationEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        ticketDetailsRepo.getAllocationData(useCaseRequestModel: params);
    return response;
  }
}
