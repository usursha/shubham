import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/language/domain/entities/language.dart';
import 'package:ops360/app/feature/language/domain/repositories/language_repository.dart';

class GetLangaugeUsecase
    extends UseCase<Either<Failure, List<Language>>, UseCaseRequestModel> {
  LanguageRepository languageRepo;
  GetLangaugeUsecase({required this.languageRepo});

  @override
  Future<Either<Failure, List<Language>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = languageRepo.getLanguages(useCaseRequestModel: params);
    return response;
  }
}
