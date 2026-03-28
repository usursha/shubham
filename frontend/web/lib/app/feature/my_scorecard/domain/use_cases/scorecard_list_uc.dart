import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';

class ScorecardListUc
    extends UseCase<Either<Failure, List<UserIncentive>>, UseCaseRequestModel> {
  MyScorecardRepo myScorecardRepo;
  ScorecardListUc({required this.myScorecardRepo});

  @override
  Future<Either<Failure, List<UserIncentive>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = myScorecardRepo.getListing(useCaseRequestModel: params);
    return response;
  }
}
