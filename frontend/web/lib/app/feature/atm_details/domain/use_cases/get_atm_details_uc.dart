import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_model.dart';
import 'package:ops360/app/feature/atm_details/domain/repository/atm_details_repository.dart';

class GetAtmDetailsUC extends UseCase<Either<Failure, AtmDetailsModel>, UseCaseRequestModel> {
  AtmDetailsRepository atmDetailsRepo;
  GetAtmDetailsUC({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, AtmDetailsModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmDetailsRepo.getAtmDetails(useCaseRequestModel: params);
    return response;
  }
}
