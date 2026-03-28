import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/data_sources/ticket_details_rds.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/atm_location_details_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/broad_category_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/customer_remark_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/mtd_uptime_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/sub_call_type_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_allocation_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_downtime_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_gallery_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_remark_history_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/update_eta_by_cm_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/repositories/ticket_details_repo.dart';

class TicketDetailsRepoImpl extends TicketDetailsRepo {
  TicketDetailsDataSource ticketDetailsDataSource;

  TicketDetailsRepoImpl({required this.ticketDetailsDataSource});

  @override
  Future<Either<Failure, TicketRemarkHistoryEntity>> getRemarkHistoryData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getRemarkHistoryData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, TicketDetailsEntity>> getTicketDetailsData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getTicketDetailsData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, MtdUptimeEntity>> getMtdUptimeData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getMtdUptimeData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, TicketDetailsGalleryEntity>> getGalleryData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getGalleryData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, TicketDetailsAllocationEntity>> getAllocationData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getAllocationData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, TicketDetailsDowntimeEntity>> getDowntimeData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getDowntimeData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, AtmLocationDetailsEntity>> getAtmLocationDetailsData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getAtmLocationDetailsData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, BroadCategoryEntity>> getBroadCategoryData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getBroadCategoryData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, SubCallTypeEntity>> getSubCallTypeData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getSubCallTypeData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CustomerRemarkEntity>> getCustomerRemarksData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.getCustomerRemarksData(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, CommentETAByCmEntity>> commentETAByCMData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await ticketDetailsDataSource.commentETAByCMData(
          useCaseRequestModel: useCaseRequestModel);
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
}
