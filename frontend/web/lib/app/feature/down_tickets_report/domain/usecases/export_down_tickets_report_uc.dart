import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import '../repositories/down_tickets_report_repository.dart';

class ExportDownTicketsReportUc
    extends UseCase<Either<Failure, String>, UseCaseRequestModel> {
  DownTicketsReportRepository atmDetailsRepo;
  ExportDownTicketsReportUc({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, String>> call({required UseCaseRequestModel params}) {
    var response =
        atmDetailsRepo.exportDownTicketsReport(useCaseRequestModel: params);
    return response;
  }
}
