import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/data_sources/bulk_mapping_detasource.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bm_filter_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bulk_ce_user_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/exited_ce_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/un_mapped_atm_model.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/repositories/bulk_mapping_repo.dart';
import 'package:ops360/app/feature/index_of_atm/data/data_sources/index_of_atm_data_source.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ce_count_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_filter_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_search_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/machines_model.dart';

import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';

class BulkMappingRepoImpl extends BulkMappingRepo {
  BulkMappingDatasource bulkMappingDataSource;

  BulkMappingRepoImpl({required this.bulkMappingDataSource});

  @override
  Future<Either<Failure, String>> bulkAssignAtm({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await bulkMappingDataSource.bulkAssignAtm(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, List<BulkCeUserDetailsModel>>> getAllCeUserList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await bulkMappingDataSource.getAllCeUserList(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, List<UnMappedAtmModel>>> getAllUnMappedAtmList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await bulkMappingDataSource.getAllUnMappedAtmList(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, List<UnMappedAtmModel>>> getAtmWithDistanceList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await bulkMappingDataSource.getAtmWithDistanceList(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, List<ExitedCeDetailsModel>>> getExitedCeDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await bulkMappingDataSource.getExitedCeDetails(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, BmFilterModel>> getFilterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await bulkMappingDataSource.getFilterData(useCaseRequestModel: useCaseRequestModel);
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
