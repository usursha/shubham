import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:monitoring/features/home/data/models/controller_model.dart';
import 'package:monitoring/features/home/domain/repositories/home_repo.dart';

class ControllerListUseCase extends UseCase<
    Either<Failure, List<ControllerModel>>, UseCaseRequestModel> {
  HomeRepository homeRepository;
  ControllerListUseCase({required this.homeRepository});

  @override
  Future<Either<Failure, List<ControllerModel>>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        homeRepository.getControllerList(useCaseRequestModel: params);
    return response;
  }
}
