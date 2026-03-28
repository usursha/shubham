
import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/repository/guidelines_repository.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/apply_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/load_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/month_year_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/repository/scorecard_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';


class ApplyFilterDataUseCase extends UseCase<Either<Failure, ApplyFilterDataEntity>, UseCaseRequestModel> {
  LeaderBoardRepository leaderBoardRepository;
  ApplyFilterDataUseCase({required this.leaderBoardRepository});

  @override
  Future<Either<Failure, ApplyFilterDataEntity>> call({required UseCaseRequestModel params,}) {
    var response = leaderBoardRepository.applyFilterDataLoad(
      useCaseRequestModel: params,
    );
    return response;
  }
}