import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:monitoring/features/login/domain/entity/login_entity.dart';
import 'package:monitoring/features/login/domain/repo/login_repository.dart';

class LoginUseCase
    extends UseCase<Either<Failure, BulkUploadEntity>, UseCaseRequestModel> {
  LoginRepository loginRepository;
  LoginUseCase({required this.loginRepository});

  @override
  Future<Either<Failure, BulkUploadEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = loginRepository.userLogin(
      useCaseRequestModel: params,
    );
    return response;
  }
}
