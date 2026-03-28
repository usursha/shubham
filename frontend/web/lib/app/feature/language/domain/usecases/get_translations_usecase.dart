import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/language/domain/repositories/language_repository.dart';

class GetTranslationsUsecase
    extends UseCase<Either<Failure, Map<String, dynamic>>, UseCaseRequestModel> {
  final LanguageRepository languageRepo;

  GetTranslationsUsecase({required this.languageRepo});

  @override
  Future<Either<Failure, Map<String, dynamic>>> call({
    required UseCaseRequestModel params,
  }) async {
    final response = await languageRepo.getTranslations(useCaseRequestModel: params);
    return response;
  }
}
