import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_response.dart';
import 'package:ops360/app/feature/index_of_ce/domain/repositories/index_of_ce_repository.dart';

class GetIndexOfCEsUc
    extends UseCase<Either<Failure, IndexOfCEIndexResponse>, UseCaseRequestModel> {
  final IndexOfCeRepository repository;

  GetIndexOfCEsUc({required this.repository});

  @override
  Future<Either<Failure, IndexOfCEIndexResponse>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getIndexOfCEs(useCaseRequestModel: params);
  }
}
