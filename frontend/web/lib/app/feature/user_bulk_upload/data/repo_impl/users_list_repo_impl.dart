import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/login/domain/entity/login_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/data_source/users_list_data_source.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_status_change_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/bulk_upload_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/chnage_password_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/group_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_creation_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_details_update_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_status_chnage_entity.dart';

import '../../domain/repo/user_List_repository.dart';

class UserListRepoImpl extends UserListRepository {
  UsersListDataSource userListDataSource;

  UserListRepoImpl({required this.userListDataSource});

  @override
  Future<Either<Failure, UsersListResponseEntity>> userList() async {
    try {
      var response = await userListDataSource.getUsersList();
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
  Future<Either<Failure, ChangePasswordEntity>> changePassword(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await userListDataSource.changePassword(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, UserCreationEntity>> newUserCreation(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await userListDataSource.newUserCreation(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, UserStatusChangeEntity>> userStatusChange(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await userListDataSource.userStatusChange(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, UserDetailsUpdateEntity>> updateUserDetails(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await userListDataSource.updateUserDetails(
          useCaseRequestModel: useCaseRequestModel);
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
  Future<Either<Failure, GroupListEntity>> groupList() async {
    try {
      var response = await userListDataSource.getGroupList();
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
  Future<Either<Failure, BulkUserUploadEntity>> bulkUpload(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var response = await userListDataSource.bulkUserUpload(
          useCaseRequestModel: useCaseRequestModel);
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
