import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';

class ScorecardFilterItemsUc extends UseCase<Either<Failure, ScoreCardFilter>, UseCaseRequestModel> {
  MyScorecardRepo myScorecardRepo;
  ScorecardFilterItemsUc({required this.myScorecardRepo});

  @override
  Future<Either<Failure, ScoreCardFilter>> call({
    required UseCaseRequestModel params,
  }) {
    var response = myScorecardRepo.getFilterItems();
    return response;
  }
}
