import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/seach_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_list_model.dart';

abstract class TeamLBRepo {
  Future<Either<Failure, SearchFilter>> getSearchFilterData();
  Future<Either<Failure, TeamLbFilter>> getFilterItems();
  Future<Either<Failure, List<TeamLBList>>> getListing({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
