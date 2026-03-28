

import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/apply_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/load_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/month_year_entity.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class LeaderBoardRepository {
  Future<Either<Failure, MonthYearEntity>> monthYearDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, LoadFilterDataEntity>> loadFilterDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, ApplyFilterDataEntity>> applyFilterDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
