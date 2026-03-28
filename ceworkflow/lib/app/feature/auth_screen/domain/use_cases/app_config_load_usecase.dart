
import 'package:ceworkflow/app/feature/auth_screen/domain/entities/app_config_entity.dart';
import 'package:ceworkflow/app/feature/auth_screen/domain/repository/auth_screen_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';


class AppConfigUseCase extends UseCase<Either<Failure, AppConfigEntity>, UseCaseRequestModel> {
  AuthScreenRepository authScreenRepository;
  AppConfigUseCase({required this.authScreenRepository});

  @override
  Future<Either<Failure, AppConfigEntity>> call({required UseCaseRequestModel params,}) {
    var response = authScreenRepository.appConfigDataLoad(
      useCaseRequestModel: params,
    );
    return response;
  }
}