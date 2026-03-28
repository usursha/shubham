import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/filter_data_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/leader_board_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/month_list_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/search_item_entity.dart';

import '../../../../../commons/download_file/download_file_entity.dart';

abstract class LeaderBoardRepository {
  Future<Either<Failure, MonthListEntity>> monthList();

  Future<Either<Failure, LeaderBoardEntity>> leaderBoardData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, SearchItemEntity>> searchItemData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, FilterDataEntity>> filterData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, DownloadFileEntity>> getExcelData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, DownloadFileEntity>> getCsvData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
