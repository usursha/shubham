import 'package:ceworkflow/app/feature/login/domain/entities/login_entity.dart';
import 'package:ceworkflow/app/feature/login/domain/repository/login_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

class LoginUseCase extends UseCase<Either<Failure, LoginEntity>, UseCaseRequestModel> {
  LoginRepository loginRepository;
  LoginUseCase({required this.loginRepository});

  @override
  Future<Either<Failure, LoginEntity>> call({required UseCaseRequestModel params,}) {
    var response = loginRepository.userLogin(
      useCaseRequestModel: params,
    );
    return response;
  }
}