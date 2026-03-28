import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_download_entity.dart';
import 'package:ops360/app/feature/ticket_archive/domain/repositories/ticket_archive_repo.dart';

class TicketArchiveDownloadDataUc extends UseCase<
    Either<Failure, TicketArchiveDownloadEntity>, UseCaseRequestModel> {
  TicketArchiveRepo ticketArchiveRepo;
  TicketArchiveDownloadDataUc({required this.ticketArchiveRepo});

  @override
  Future<Either<Failure, TicketArchiveDownloadEntity>> call({
    required UseCaseRequestModel params,
  }) {
    print("Download UC");
    var response = ticketArchiveRepo.filterData(useCaseRequestModel: params);
    return response;
  }
}
