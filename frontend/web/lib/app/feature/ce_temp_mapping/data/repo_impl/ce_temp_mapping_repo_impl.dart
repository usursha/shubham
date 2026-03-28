

import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_temp_mapping/domain/entities/ce_mapping_details_entity.dart';


import '../../domain/repository/ce_temp_mapping_repository.dart';
import '../data_source/ce_temp_mapping_data_source.dart';

class CeTempMappingRepoImpl extends CeTempMappingRepository {

  CeTempMappingDataSource manualAssignedCeDataSource;

  CeTempMappingRepoImpl({required this.manualAssignedCeDataSource});

  @override
  Future<Either<Failure, CeMappingDetailsEntity>> ceMappingDetailsData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await manualAssignedCeDataSource.getCeMappingDetails(useCaseRequestModel: useCaseRequestModel);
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