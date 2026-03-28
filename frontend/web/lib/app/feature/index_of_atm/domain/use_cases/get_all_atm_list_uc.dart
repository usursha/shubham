import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/bank_data_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';

class GetAllATMListUc extends UseCase<Either<Failure, IndexOfAtmListModel>, UseCaseRequestModel> {
  IndexOfAtmRepo indexOfAtmRepo;
  GetAllATMListUc({required this.indexOfAtmRepo});

  @override
  Future<Either<Failure, IndexOfAtmListModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = indexOfAtmRepo.getAllATMList(useCaseRequestModel: params);
    return response;
  }
}
