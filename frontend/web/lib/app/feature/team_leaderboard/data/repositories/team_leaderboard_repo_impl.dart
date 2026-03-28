import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/data_sources/my_scorecard_rds.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';
import 'package:ops360/app/feature/team_leaderboard/data/data_sources/team_leaderboard_rds.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/seach_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_list_model.dart';
import 'package:ops360/app/feature/team_leaderboard/domain/repositories/team_leaderboard_repo.dart';

class TeamLBRepoImpl extends TeamLBRepo {
  TeamLBDataSource teamLBDataSource;

  TeamLBRepoImpl({required this.teamLBDataSource});

  @override
  Future<Either<Failure, SearchFilter>> getSearchFilterData() async {
    try {
      var response = await teamLBDataSource.getSearchFilterData();
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
        );
      }
    } on ServerException {
      return const Left(
        ServerFailure('An error has occurred'),
      );
    } on SocketException {
      return const Left(
        ConnectionFailure('Failed to connect to the network'),
      );
    }
  }

  @override
  Future<Either<Failure, TeamLbFilter>> getFilterItems() async {
    try {
      var response = await teamLBDataSource.getFilterItems();
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
        );
      }
    } on ServerException {
      return const Left(
        ServerFailure('An error has occurred'),
      );
    } on SocketException {
      return const Left(
        ConnectionFailure('Failed to connect to the network'),
      );
    }
  }

  @override
  Future<Either<Failure, List<TeamLBList>>> getListing({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await teamLBDataSource.getListing(useCaseRequestModel: useCaseRequestModel);
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
        );
      }
    } on ServerException {
      return const Left(
        ServerFailure('An error has occurred'),
      );
    } on SocketException {
      return const Left(
        ConnectionFailure('Failed to connect to the network'),
      );
    }
  }
}
