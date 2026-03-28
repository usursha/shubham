import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/atm_details/data/data_source/atm_details_data_source.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_details_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_list_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_remark_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_filter_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/atm_details_model.dart';
import 'package:ops360/app/feature/atm_details/data/models/status_and_down_time_model.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/photo_video_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ticket_filter.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/ticket_response.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';
import '../../domain/repository/atm_details_repository.dart';

class AtmDetailsRepositoryImpl extends AtmDetailsRepository {
  AtmDetailsDataSource atmDetailsDataSource;

  AtmDetailsRepositoryImpl({required this.atmDetailsDataSource});

  @override
  Future<Either<Failure, PhotoVideoEntity>> photoVideoDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var response = await atmDetailsDataSource.getPhotoVideo(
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
  Future<Either<Failure, CmWiseBankList>> getMTDUptimeChart(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getMTDUptimeChart(
        useCaseRequestModel: useCaseRequestModel,
      );
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(
              response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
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
  Future<Either<Failure, List<TicketRaisedModel>>> getTicketRaisedChart(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getTicketRaisedChart(
        useCaseRequestModel: useCaseRequestModel,
      );
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(
              response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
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
  Future<Either<Failure, StatusAndDownTimeModel>> getStatusAndDownTime(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getStatusAndDownTime(
        useCaseRequestModel: useCaseRequestModel,
      );
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(
              response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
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
  Future<Either<Failure, TicketSummaryFilter>> getTicketFilters(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getTicketFilters(
        useCaseRequestModel: useCaseRequestModel,
      );
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(
              response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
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
  Future<Either<Failure, TicketResponse>> getTicketResponse(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getTicketResponse(
        useCaseRequestModel: useCaseRequestModel,
      );
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(
              response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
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
  Future<Either<Failure, List<TicketItem>>> getTicketSearchList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getTicketSearchList(
        useCaseRequestModel: useCaseRequestModel,
      );
      if (response.status == RequestStatus.SUCCESS) {
        return Right(
          response.body!,
        );
      } else {
        return Left(
          Error(
              response.message ?? RequestStatus.SOMETHING_WENT_WRONG.message!),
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
  Future<Either<Failure, AtmDetailsModel>> getAtmDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getAtmDetails(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, AtmDetailsFilterModel>> getGalleryFilterData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getGalleryFilterData(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, ADGImageDetailsModel>> getGalleryImageDetails(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getGalleryImageDetails(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, List<ADGImageRemarkModel>>> getGalleryImageDetailsRemarkDates(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getGalleryImageDetailsRemarkDates(
        useCaseRequestModel: useCaseRequestModel,
      );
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
  Future<Either<Failure, List<ADGImageListModel>>> getGalleryImageList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await atmDetailsDataSource.getGalleryImageList(
        useCaseRequestModel: useCaseRequestModel,
      );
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
