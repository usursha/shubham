import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/broad_category_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class BroadCategoryUc
    extends UseCase<Either<Failure, BroadCategoryEntity>, UseCaseRequestModel> {
  TicketDetailsRepo ticketDetailsRepo;
  BroadCategoryUc({required this.ticketDetailsRepo});

  @override
  Future<Either<Failure, BroadCategoryEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        ticketDetailsRepo.getBroadCategoryData(useCaseRequestModel: params);
    return response;
  }
}
