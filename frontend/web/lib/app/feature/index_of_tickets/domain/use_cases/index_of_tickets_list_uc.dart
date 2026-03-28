import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/entities/index_of_tickets_list_entity.dart';
import 'package:ops360/app/feature/index_of_tickets/domain/repositories/index_of_tickets_repo.dart';

class IndexOfTicketsListUc extends UseCase<
    Either<Failure, IndexOfTicketsListEntity>, UseCaseRequestModel> {
  IndexOfTicketsRepo indexOfTicketsRepo;
  IndexOfTicketsListUc({required this.indexOfTicketsRepo});

  @override
  Future<Either<Failure, IndexOfTicketsListEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        indexOfTicketsRepo.getTicketDetailsData(useCaseRequestModel: params);
    return response;
  }
}
