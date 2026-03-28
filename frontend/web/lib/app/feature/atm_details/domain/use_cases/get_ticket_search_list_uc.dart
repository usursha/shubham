import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

import '../entities/ticket_response.dart';
import '../repository/atm_details_repository.dart';

class GetTicketSearchListUc
    extends UseCase<Either<Failure, List<TicketItem>>, UseCaseRequestModel> {
  final AtmDetailsRepository atmDetailsRepo;

  GetTicketSearchListUc({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, List<TicketItem>>> call(
      {required UseCaseRequestModel params}) {
    return atmDetailsRepo.getTicketSearchList(
      useCaseRequestModel: params,
    );
  }
}
