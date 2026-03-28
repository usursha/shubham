import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_details/data/models/status_and_down_time_model.dart';
import 'package:ops360/app/feature/atm_details/domain/repository/atm_details_repository.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';

class StatusAndDownTimeUC extends UseCase<Either<Failure, StatusAndDownTimeModel>, UseCaseRequestModel> {
  AtmDetailsRepository atmDetailsRepo;
  StatusAndDownTimeUC({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, StatusAndDownTimeModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmDetailsRepo.getStatusAndDownTime(useCaseRequestModel: params);
    return response;
  }
}
