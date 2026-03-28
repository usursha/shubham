import 'package:ceworkflow/app/feature/auth_screen/domain/entities/app_config_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class AuthScreenRepository {
  Future<Either<Failure, AppConfigEntity>> appConfigDataLoad({
    required UseCaseRequestModel useCaseRequestModel,
  });

}
