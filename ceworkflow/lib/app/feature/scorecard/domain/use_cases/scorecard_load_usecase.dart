
import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/repository/guidelines_repository.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/repository/scorecard_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';


class ScoreCardUseCase extends UseCase<Either<Failure, ScoreCardEntity>, UseCaseRequestModel> {
  ScoreCardRepository scoreCardRepository;
  ScoreCardUseCase({required this.scoreCardRepository});

  @override
  Future<Either<Failure, ScoreCardEntity>> call({required UseCaseRequestModel params,}) {
    var response = scoreCardRepository.scoreCardDataLoad(
      useCaseRequestModel: params,
    );
    return response;
  }
}