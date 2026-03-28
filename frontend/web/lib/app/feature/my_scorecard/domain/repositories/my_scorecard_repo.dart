import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';

abstract class MyScorecardRepo {
  Future<Either<Failure, TotalTeamMembers>> totalTeamMembers();
  Future<Either<Failure, ScoreCardFilter>> getFilterItems();
  Future<Either<Failure, List<UserIncentive>>> getListing({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
