import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_download_entity.dart';
import 'package:ops360/app/feature/ticket_archive/domain/entities/ticket_archive_entity.dart';

abstract class TicketArchiveRepo {
  Future<Either<Failure, TicketArchiveEntity>> getTicketList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, TicketArchiveDownloadEntity>> filterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
