import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/repositories/team_leaderboard_repo.dart';

class TeamLBFilterItemsUc extends UseCase<Either<Failure, TeamLbFilter>, UseCaseRequestModel> {
  TeamLBRepo teamLBRepo;
  TeamLBFilterItemsUc({required this.teamLBRepo});

  @override
  Future<Either<Failure, TeamLbFilter>> call({
    required UseCaseRequestModel params,
  }) {
    var response = teamLBRepo.getFilterItems();
    return response;
  }
}
