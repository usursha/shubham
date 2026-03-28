import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/customer_remark_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class CustomerRemarkUc extends UseCase<Either<Failure, CustomerRemarkEntity>,
    UseCaseRequestModel> {
  TicketDetailsRepo ticketDetailsRepo;
  CustomerRemarkUc({required this.ticketDetailsRepo});

  @override
  Future<Either<Failure, CustomerRemarkEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        ticketDetailsRepo.getCustomerRemarksData(useCaseRequestModel: params);
    return response;
  }
}
