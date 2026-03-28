import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/leader_board/data/data_sources/leader_board_datasource.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/filter_data_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/leader_board_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/month_list_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/search_item_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/repositories/leader_board_repository.dart';

class LeaderBoardRepoImpl extends LeaderBoardRepository {
  LeaderBoardDatasource leaderBoardDatasource;

  LeaderBoardRepoImpl({required this.leaderBoardDatasource});

  @override
  Future<Either<Failure, MonthListEntity>> monthList() async {
    try {
      var response = await leaderBoardDatasource.getMonthList();
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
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
  Future<Either<Failure, LeaderBoardEntity>> leaderBoardData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await leaderBoardDatasource.getLeaderBoardData(useCaseRequestModel: useCaseRequestModel);
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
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
  Future<Either<Failure, SearchItemEntity>> searchItemData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await leaderBoardDatasource.getSearchItemData(useCaseRequestModel: useCaseRequestModel);
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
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
  Future<Either<Failure, FilterDataEntity>> filterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await leaderBoardDatasource.getFilterData(useCaseRequestModel: useCaseRequestModel);
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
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
  Future<Either<Failure, DownloadFileEntity>> getExcelData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await leaderBoardDatasource.getExcelData(useCaseRequestModel: useCaseRequestModel);
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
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
  Future<Either<Failure, DownloadFileEntity>> getCsvData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await leaderBoardDatasource.getCsvData(useCaseRequestModel: useCaseRequestModel);
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(response.message ?? response.message!),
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
