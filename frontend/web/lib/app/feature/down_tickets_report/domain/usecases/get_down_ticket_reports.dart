import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_ticket_report.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/repositories/down_tickets_report_repository.dart';

class GetDownTicketsReports extends UseCase<
    Either<Failure, DownTicketReportResponse>, UseCaseRequestModel> {
  DownTicketsReportRepository atmDetailsRepo;
  GetDownTicketsReports({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, DownTicketReportResponse>> call(
      {required UseCaseRequestModel params}) {
    var response = atmDetailsRepo.getDownReports(useCaseRequestModel: params);
    return response;
  }
}
