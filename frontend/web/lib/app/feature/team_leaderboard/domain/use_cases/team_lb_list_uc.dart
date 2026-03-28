import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_list_model.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/repositories/team_leaderboard_repo.dart';

class TeamLBListUc extends UseCase<Either<Failure, List<TeamLBList>>, UseCaseRequestModel> {
  TeamLBRepo teamLBRepo;
  TeamLBListUc({required this.teamLBRepo});

  @override
  Future<Either<Failure, List<TeamLBList>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = teamLBRepo.getListing(useCaseRequestModel: params);
    return response;
  }
}
