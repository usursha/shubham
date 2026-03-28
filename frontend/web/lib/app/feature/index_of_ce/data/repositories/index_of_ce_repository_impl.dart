import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_ce/data/datasources/index_of_ce_data_source.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_atm_transaction_summary.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_mtd_uptime.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_summary.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_up_down_count.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_filters.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_response.dart';
import 'package:ops360/app/feature/index_of_ce/domain/repositories/index_of_ce_repository.dart';

class IndexOfCeRepositoryImpl implements IndexOfCeRepository {
  final IndexOfCeDataSource _ceDataSource;

  IndexOfCeRepositoryImpl(this._ceDataSource);
  @override
  Future<Either<Failure, IndexOfCEIndexResponse>> getIndexOfCEs({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getIndexOfCEs(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, List<String>>> getIndexOfCEsSearchData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getIndexOfCEsSearchData(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, String>> getTransactionLastUpdatedDateTime({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getTransactionLastUpdatedDateTime(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, IndexOfCEFilters>> getIndexOfCEFilters({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getIndexOfCEFilters(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CeDetaillsAtmListModel>> getCEATMList({required UseCaseRequestModel useCaseRequestModel}) async {
    // try {
    var response = await _ceDataSource.getCEATMList(useCaseRequestModel: useCaseRequestModel);
    if (response.status == RequestStatus.SUCCESS) {
      return Right(
        response.body!,
      );
    } else {
      return Left(
        Error(response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
      );
    }
    // } on ServerException {
    //   return const Left(
    //     ServerFailure('An error has occurred'),
    //   );
    // } on SocketException {
    //   return const Left(
    //     ConnectionFailure('Failed to connect to the network'),
    //   );
    // }
  }

  @override
  Future<Either<Failure, List<String>>> getCEATMListSearchData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getCEATMListSearchData(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CEATMTransactionSummary>> getCEATMTransactionSummary({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getCEATMTransactionSummary(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CEUpDownCount>> getCEMachineUpDownCount({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getCEMachineUpDownCount(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CeMtdUptime>> getCEWiseBankListMtdUptime({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getCEWiseBankListMtdUptime(useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CESummary>> getCESummary({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await _ceDataSource.getCESummary(useCaseRequestModel: useCaseRequestModel);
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
