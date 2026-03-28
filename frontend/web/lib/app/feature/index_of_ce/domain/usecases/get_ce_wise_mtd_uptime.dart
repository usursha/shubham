import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

import 'package:ops360/app/feature/index_of_ce/domain/repositories/index_of_ce_repository.dart';

import '../entities/ce_mtd_uptime.dart';

class GetCEWiseBankListMtdUptimeUc extends UseCase<Either<Failure, CeMtdUptime>, UseCaseRequestModel> {
  final IndexOfCeRepository repository;

  GetCEWiseBankListMtdUptimeUc({required this.repository});

  @override
  Future<Either<Failure, CeMtdUptime>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getCEWiseBankListMtdUptime(useCaseRequestModel: params);
  }
}
