import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_filters.dart';
import 'package:ops360/app/feature/index_of_ce/domain/repositories/index_of_ce_repository.dart';

class GetIndexOfCEFiltersUc
    extends UseCase<Either<Failure, IndexOfCEFilters>, UseCaseRequestModel> {
  final IndexOfCeRepository repository;

  GetIndexOfCEFiltersUc({required this.repository});

  @override
  Future<Either<Failure, IndexOfCEFilters>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getIndexOfCEFilters(useCaseRequestModel: params);
  }
}
