import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

import 'package:ops360/app/feature/index_of_ce/domain/repositories/index_of_ce_repository.dart';

import '../entities/ce_up_down_count.dart';

class GetCEMachineUpDownCountUc extends UseCase<Either<Failure, CEUpDownCount>, UseCaseRequestModel> {
  final IndexOfCeRepository repository;

  GetCEMachineUpDownCountUc({required this.repository});

  @override
  Future<Either<Failure, CEUpDownCount>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getCEMachineUpDownCount(useCaseRequestModel: params);
  }
}
