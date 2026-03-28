import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

import '../entities/ticket_filter.dart';
import '../repository/atm_details_repository.dart';

class GetTicketFiltersUC
    extends UseCase<Either<Failure, TicketSummaryFilter>, UseCaseRequestModel> {
  final AtmDetailsRepository atmDetailsRepo;

  GetTicketFiltersUC({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, TicketSummaryFilter>> call({
    required UseCaseRequestModel params,
  }) {
    return atmDetailsRepo.getTicketFilters(
      useCaseRequestModel: params,
    );
  }
}