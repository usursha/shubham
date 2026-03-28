import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_details/domain/repository/atm_details_repository.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';

class GetADTicketRaisedChartUC extends UseCase<Either<Failure, List<TicketRaisedModel>>, UseCaseRequestModel> {
  AtmDetailsRepository atmDetailsRepo;
  GetADTicketRaisedChartUC({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, List<TicketRaisedModel>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmDetailsRepo.getTicketRaisedChart(useCaseRequestModel: params);
    return response;
  }
}
