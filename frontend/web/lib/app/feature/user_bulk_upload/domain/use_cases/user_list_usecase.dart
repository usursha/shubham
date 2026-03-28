import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/bulk_upload_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/chnage_password_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/group_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_creation_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_details_update_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_status_chnage_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/repo/user_List_repository.dart';

class UserListUseCase
    extends UseCase<Either<Failure, UsersListResponseEntity>, String> {
  UserListRepository userListRepository;
  UserListUseCase({required this.userListRepository});

  @override
  Future<Either<Failure, UsersListResponseEntity>> call({
    required String params,
  }) {
    var response = userListRepository.userList();
    return response;
  }
}

class ChangePasswordUseCase extends UseCase<
    Either<Failure, ChangePasswordEntity>, UseCaseRequestModel> {
  UserListRepository userListRepository;
  ChangePasswordUseCase({required this.userListRepository});

  @override
  Future<Either<Failure, ChangePasswordEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = userListRepository.changePassword(
      useCaseRequestModel: params,
    );
    return response;
  }
}

class UseCreationUseCase
    extends UseCase<Either<Failure, UserCreationEntity>, UseCaseRequestModel> {
  UserListRepository userListRepository;
  UseCreationUseCase({required this.userListRepository});

  @override
  Future<Either<Failure, UserCreationEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = userListRepository.newUserCreation(
      useCaseRequestModel: params,
    );
    return response;
  }
}

class UserStatusChangeUseCase extends UseCase<
    Either<Failure, UserStatusChangeEntity>, UseCaseRequestModel> {
  UserListRepository userListRepository;
  UserStatusChangeUseCase({required this.userListRepository});

  @override
  Future<Either<Failure, UserStatusChangeEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = userListRepository.userStatusChange(
      useCaseRequestModel: params,
    );
    return response;
  }
}

class UpdateUserDetailsUseCase extends UseCase<
    Either<Failure, UserDetailsUpdateEntity>, UseCaseRequestModel> {
  UserListRepository userListRepository;
  UpdateUserDetailsUseCase({required this.userListRepository});

  @override
  Future<Either<Failure, UserDetailsUpdateEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = userListRepository.updateUserDetails(
      useCaseRequestModel: params,
    );
    return response;
  }
}

class GroupListUseCase
    extends UseCase<Either<Failure, GroupListEntity>, String> {
  UserListRepository userListRepository;
  GroupListUseCase({required this.userListRepository});

  @override
  Future<Either<Failure, GroupListEntity>> call({
    required String params,
  }) {
    var response = userListRepository.groupList();
    return response;
  }
}

class BulkUploadUseCase extends UseCase<Either<Failure, BulkUserUploadEntity>,
    UseCaseRequestModel> {
  UserListRepository userListRepository;
  BulkUploadUseCase({required this.userListRepository});

  @override
  Future<Either<Failure, BulkUserUploadEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = userListRepository.bulkUpload(
      useCaseRequestModel: params,
    );
    return response;
  }
}
