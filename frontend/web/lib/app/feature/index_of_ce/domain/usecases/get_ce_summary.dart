import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_summary.dart';
import 'package:ops360/app/feature/index_of_ce/domain/repositories/index_of_ce_repository.dart';

class GetCESummaryUc extends UseCase<Either<Failure, CESummary>, UseCaseRequestModel> {
  final IndexOfCeRepository repository;

  GetCESummaryUc({required this.repository});

  @override
  Future<Either<Failure, CESummary>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getCESummary(useCaseRequestModel: params);
  }
}
