import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import '../repositories/down_tickets_report_repository.dart';

class GetDownTicketsReportSearchDataUc
    extends UseCase<Either<Failure, List<String>>, UseCaseRequestModel> {
  DownTicketsReportRepository atmDetailsRepo;
  GetDownTicketsReportSearchDataUc({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, List<String>>> call(
      {required UseCaseRequestModel params}) {
    var response =
        atmDetailsRepo.getDownTicketsSearchData(useCaseRequestModel: params);
    return response;
  }
}
