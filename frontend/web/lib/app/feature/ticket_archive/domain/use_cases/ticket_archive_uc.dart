import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_entity.dart';
import 'package:ops360/app/feature/ticket_archive/domain/repositories/ticket_archive_repo.dart';

class TicketArchiveUc
    extends UseCase<Either<Failure, TicketArchiveEntity>, UseCaseRequestModel> {
  TicketArchiveRepo ticketArchiveRepo;
  TicketArchiveUc({required this.ticketArchiveRepo});

  @override
  Future<Either<Failure, TicketArchiveEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = ticketArchiveRepo.getTicketList(useCaseRequestModel: params);
    return response;
  }
}
