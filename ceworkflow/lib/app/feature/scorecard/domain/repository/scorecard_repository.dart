

import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class ScoreCardRepository {
  Future<Either<Failure, ScoreCardEntity>> scoreCardDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  });

}
