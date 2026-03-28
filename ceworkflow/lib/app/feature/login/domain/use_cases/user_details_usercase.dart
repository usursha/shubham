
import 'package:ceworkflow/app/feature/login/domain/entities/user_details_entity.dart';
import 'package:ceworkflow/app/feature/login/domain/repository/login_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

class UserDetailsUseCase extends UseCase<Either<Failure, UserDetailsEntity>, UseCaseRequestModel> {
  LoginRepository loginRepository;
  UserDetailsUseCase({required this.loginRepository});

  @override
  Future<Either<Failure, UserDetailsEntity>> call({required UseCaseRequestModel params,}) {
    var response = loginRepository.userDetails(
      useCaseRequestModel: params,
    );
    return response;
  }
}