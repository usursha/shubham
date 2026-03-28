import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';

class GetTicketRaisedChartUC extends UseCase<Either<Failure, List<TicketRaisedModel>>, UseCaseRequestModel> {
  IndexOfAtmRepo indexOfAtmRepo;
  GetTicketRaisedChartUC({required this.indexOfAtmRepo});

  @override
  Future<Either<Failure, List<TicketRaisedModel>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = indexOfAtmRepo.getTicketRaisedChart();
    return response;
  }
}
