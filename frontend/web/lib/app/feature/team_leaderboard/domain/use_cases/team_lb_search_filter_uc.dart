import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/seach_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/repositories/team_leaderboard_repo.dart';

class TeamLBSearchFilterUc extends UseCase<Either<Failure, SearchFilter>, UseCaseRequestModel> {
  TeamLBRepo teamLBRepo;
  TeamLBSearchFilterUc({required this.teamLBRepo});

  @override
  Future<Either<Failure, SearchFilter>> call({
    required UseCaseRequestModel params,
  }) {
    var response = teamLBRepo.getSearchFilterData();
    return response;
  }
}
