import 'dart:io';

import 'package:ceworkflow/app/feature/absent_request/data/data_source/absent_request_data_source.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_absent_slot_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_leave_type_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_reason_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/entities/absent_request_submit_leave_entity.dart';
import 'package:ceworkflow/app/feature/absent_request/domain/repository/absent_request_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

class AbsentRequestRepositoryImpl extends AbsentRequestRepository {
  AbsentRequestDataSource absentRequestDataSource;

  AbsentRequestRepositoryImpl({required this.absentRequestDataSource});

  @override
  Future<Either<Failure, AbsentRequestReasonEntity>> getReasonData({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await absentRequestDataSource.getReasonData(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, AbsentRequestLeaveTypeEntity>> getLeaveTypeData({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await absentRequestDataSource.getLeaveTypeData(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, AbsentRequestAbsentSlotEntity>> getAbsentSlotData({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await absentRequestDataSource.getAbsentSlotData(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, AbsentRequestSubmitLeaveEntity>> submitLeave({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await absentRequestDataSource.submitLeave(
        useCaseRequestModel: useCaseRequestModel,
      );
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
