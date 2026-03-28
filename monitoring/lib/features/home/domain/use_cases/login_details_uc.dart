import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:monitoring/features/home/data/models/loginDetails.dart';
import 'package:monitoring/features/home/domain/repositories/home_repo.dart';

class LoginDetailsUseCase
    extends UseCase<Either<Failure, LoginDetails>, UseCaseRequestModel> {
  HomeRepository homeRepository;
  LoginDetailsUseCase({required this.homeRepository});

  @override
  Future<Either<Failure, LoginDetails>> call({
    required UseCaseRequestModel params,
  }) {
    var response = homeRepository.getLoginDetails();
    return response;
  }
}
