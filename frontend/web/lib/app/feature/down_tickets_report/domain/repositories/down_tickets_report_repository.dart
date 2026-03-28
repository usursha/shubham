import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_ticket_report.dart';
import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_tickets_report_filter.dart';

abstract class DownTicketsReportRepository {
  Future<Either<Failure, DownTicketsFilter>> getDownTicketsFilters(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<Either<Failure, DownTicketReportResponse>> getDownReports(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<Either<Failure, List<String>>> getDownTicketsSearchData(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<Either<Failure, String>> exportDownTicketsReport(
      {required UseCaseRequestModel useCaseRequestModel});
}
