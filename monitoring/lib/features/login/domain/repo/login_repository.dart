import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:monitoring/features/login/data/model/logout_model.dart';
import 'package:monitoring/features/login/domain/entity/login_entity.dart';

abstract class LoginRepository {
  Future<Either<Failure, BulkUploadEntity>> userLogin({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, LogoutModel>> onLogout({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
