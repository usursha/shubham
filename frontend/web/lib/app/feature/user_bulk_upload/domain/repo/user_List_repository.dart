import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/login/domain/entity/login_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_status_change_request_model.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/chnage_password_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/group_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_creation_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_details_update_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_list_entity.dart';
import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_status_chnage_entity.dart';

import '../entity/bulk_upload_entity.dart';

abstract class UserListRepository {
  Future<Either<Failure, UsersListResponseEntity>> userList();

  Future<Either<Failure, ChangePasswordEntity>> changePassword({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, UserCreationEntity>> newUserCreation({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, UserStatusChangeEntity>> userStatusChange({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, UserDetailsUpdateEntity>> updateUserDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, BulkUserUploadEntity>> bulkUpload({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, GroupListEntity>> groupList();
}
