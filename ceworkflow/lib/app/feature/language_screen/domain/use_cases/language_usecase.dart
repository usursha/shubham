import 'package:ceworkflow/app/feature/language_screen/domain/entities/language_entity.dart';
import 'package:ceworkflow/app/feature/language_screen/domain/repository/language_repository.dart';
import 'package:ceworkflow/app/feature/login/domain/repository/login_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

class LanguageUseCase extends UseCase<Either<Failure, LanguageEntity>, UseCaseRequestModel> {
  LanguageRepository languageRepository;
  LanguageUseCase({required this.languageRepository});

  @override
  Future<Either<Failure, LanguageEntity>> call({required UseCaseRequestModel params,}) {
    var response = languageRepository.loadLanguages(
      useCaseRequestModel: params,
    );
    return response;
  }
}