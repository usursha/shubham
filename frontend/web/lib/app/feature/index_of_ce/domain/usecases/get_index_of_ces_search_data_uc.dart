import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/index_of_ce/domain/repositories/index_of_ce_repository.dart';

class GetIndexOfCEsSearchDataUc
    extends UseCase<Either<Failure, List<String>>, UseCaseRequestModel> {
  final IndexOfCeRepository repository;

  GetIndexOfCEsSearchDataUc({required this.repository});

  @override
  Future<Either<Failure, List<String>>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getIndexOfCEsSearchData(useCaseRequestModel: params);
  }
}
