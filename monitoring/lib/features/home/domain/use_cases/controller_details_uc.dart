import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:monitoring/features/home/data/models/api_response_model.dart';
import 'package:monitoring/features/home/domain/repositories/home_repo.dart';

class ControllerDetailsUseCase
    extends UseCase<Either<Failure, List<ApiModel>>, UseCaseRequestModel> {
  HomeRepository homeRepository;
  ControllerDetailsUseCase({required this.homeRepository});

  @override
  Future<Either<Failure, List<ApiModel>>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        homeRepository.getControllerDetails(useCaseRequestModel: params);
    return response;
  }
}
