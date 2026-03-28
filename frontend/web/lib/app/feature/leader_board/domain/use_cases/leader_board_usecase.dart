import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/filter_data_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/leader_board_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/month_list_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/search_item_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/repositories/leader_board_repository.dart';

class MonthListUseCase extends UseCase<Either<Failure, MonthListEntity>, String> {
  LeaderBoardRepository leaderBoardRepository;
  MonthListUseCase({required this.leaderBoardRepository});

  @override
  Future<Either<Failure, MonthListEntity>> call({
    required String params,
  }) {
    var response = leaderBoardRepository.monthList();
    return response;
  }
}

class LeaderBoardDataUseCase extends UseCase<Either<Failure, LeaderBoardEntity>, UseCaseRequestModel> {
  LeaderBoardRepository leaderBoardRepository;
  LeaderBoardDataUseCase({required this.leaderBoardRepository});

  @override
  Future<Either<Failure, LeaderBoardEntity>> call({required UseCaseRequestModel params}) {
    var response = leaderBoardRepository.leaderBoardData(useCaseRequestModel: params);
    return response;
  }
}

class SearchItemDataUseCase extends UseCase<Either<Failure, SearchItemEntity>, UseCaseRequestModel> {
  LeaderBoardRepository leaderBoardRepository;
  SearchItemDataUseCase({required this.leaderBoardRepository});

  @override
  Future<Either<Failure, SearchItemEntity>> call({required UseCaseRequestModel params}) {
    var response = leaderBoardRepository.searchItemData(useCaseRequestModel: params);
    return response;
  }
}

class FilterDataUseCase extends UseCase<Either<Failure, FilterDataEntity>, UseCaseRequestModel> {
  LeaderBoardRepository leaderBoardRepository;
  FilterDataUseCase({required this.leaderBoardRepository});

  @override
  Future<Either<Failure, FilterDataEntity>> call({required UseCaseRequestModel params}) {
    var response = leaderBoardRepository.filterData(useCaseRequestModel: params);
    return response;
  }
}

class DownloadDataUseCase extends UseCase<Either<Failure, DownloadFileEntity>, UseCaseRequestModel> {
  LeaderBoardRepository leaderBoardRepository;
  DownloadDataUseCase({required this.leaderBoardRepository});

  @override
  Future<Either<Failure, DownloadFileEntity>> call({required UseCaseRequestModel params}) {
    var response = leaderBoardRepository.getExcelData(useCaseRequestModel: params);
    return response;
  }
}

class DownloadCsvDataUseCase extends UseCase<Either<Failure, DownloadFileEntity>, UseCaseRequestModel> {
  LeaderBoardRepository leaderBoardRepository;
  DownloadCsvDataUseCase({required this.leaderBoardRepository});

  @override
  Future<Either<Failure, DownloadFileEntity>> call({required UseCaseRequestModel params}) {
    var response = leaderBoardRepository.getCsvData(useCaseRequestModel: params);
    return response;
  }
}
