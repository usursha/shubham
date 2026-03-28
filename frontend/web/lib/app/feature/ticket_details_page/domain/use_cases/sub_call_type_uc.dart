import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/sub_call_type_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class SubCallTypeUc
    extends UseCase<Either<Failure, SubCallTypeEntity>, UseCaseRequestModel> {
  TicketDetailsRepo ticketDetailsRepo;
  SubCallTypeUc({required this.ticketDetailsRepo});

  @override
  Future<Either<Failure, SubCallTypeEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        ticketDetailsRepo.getSubCallTypeData(useCaseRequestModel: params);
    return response;
  }
}
