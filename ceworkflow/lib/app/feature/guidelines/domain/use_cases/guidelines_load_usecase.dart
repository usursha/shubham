
import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/repository/guidelines_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';


class GuidelinesUseCase extends UseCase<Either<Failure, GuidelinesEntity>, UseCaseRequestModel> {
  GuidelinesRepository guidelinesRepository;
  GuidelinesUseCase({required this.guidelinesRepository});

  @override
  Future<Either<Failure, GuidelinesEntity>> call({required UseCaseRequestModel params,}) {
    var response = guidelinesRepository.guidelinesDataLoad(
      useCaseRequestModel: params,
    );
    return response;
  }
}