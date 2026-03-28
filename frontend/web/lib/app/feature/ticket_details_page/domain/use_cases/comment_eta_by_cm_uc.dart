import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/update_eta_by_cm_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class CommentETAByCmUc extends UseCase<Either<Failure, CommentETAByCmEntity>,
    UseCaseRequestModel> {
  TicketDetailsRepo ticketDetailsRepo;
  CommentETAByCmUc({required this.ticketDetailsRepo});

  @override
  Future<Either<Failure, CommentETAByCmEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        ticketDetailsRepo.commentETAByCMData(useCaseRequestModel: params);
    return response;
  }
}
