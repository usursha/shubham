import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';

import '../../../index_of_atm/data/models/index_of_atm_list_model.dart';
import '../repositories/index_of_ce_repository.dart';


class GetCEATMListUc
    extends UseCase<Either<Failure, CeDetaillsAtmListModel>, UseCaseRequestModel> {
  final IndexOfCeRepository repository;

  GetCEATMListUc({required this.repository});

  @override
  Future<Either<Failure, CeDetaillsAtmListModel>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getCEATMList(useCaseRequestModel: params);
  }
}
