import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/repositories/atm_wise_report_repo.dart';

class AtmReportSearchUc extends UseCase<Either<Failure, List<String>>, UseCaseRequestModel> {
  AtmWiseReportRepo atmWiseReportRepo;
  AtmReportSearchUc({required this.atmWiseReportRepo});

  @override
  Future<Either<Failure, List<String>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmWiseReportRepo.getSearchData(useCaseRequestModel: params);
    return response;
  }
}
