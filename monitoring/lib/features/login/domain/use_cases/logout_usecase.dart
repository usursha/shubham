import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:monitoring/features/login/data/model/logout_model.dart';
import 'package:monitoring/features/login/domain/repo/login_repository.dart';

class LogoutUseCase
    extends UseCase<Either<Failure, LogoutModel>, UseCaseRequestModel> {
  LoginRepository loginRepository;
  LogoutUseCase({required this.loginRepository});

  @override
  Future<Either<Failure, LogoutModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = loginRepository.onLogout(
      useCaseRequestModel: params,
    );
    return response;
  }
}
