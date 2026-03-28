

import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/login/domain/entities/login_entity.dart';
import 'package:ceworkflow/app/feature/login/domain/entities/user_details_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class LoginRepository {
  Future<Either<Failure, LoginEntity>> userLogin({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, UserDetailsEntity>> userDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
