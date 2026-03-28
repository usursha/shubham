import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/language/domain/entities/language.dart';

abstract class LanguageRepository {
  Future<Either<Failure, List<Language>>> getLanguages(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, Map<String, dynamic>>> getTranslations(
      {required UseCaseRequestModel useCaseRequestModel});
}
