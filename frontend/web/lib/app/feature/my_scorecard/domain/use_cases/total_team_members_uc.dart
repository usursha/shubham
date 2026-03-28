import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';

class TotalTeamMembersUc
    extends UseCase<Either<Failure, TotalTeamMembers>, UseCaseRequestModel> {
  MyScorecardRepo myScorecardRepo;
  TotalTeamMembersUc({required this.myScorecardRepo});

  @override
  Future<Either<Failure, TotalTeamMembers>> call({
    required UseCaseRequestModel params,
  }) {
    var response = myScorecardRepo.totalTeamMembers();
    return response;
  }
}
