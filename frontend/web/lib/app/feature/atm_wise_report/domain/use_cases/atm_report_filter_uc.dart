import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_wise_report/data/models/atm_report_filter_model.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/repositories/atm_wise_report_repo.dart';

class AtmReportFilterUc extends UseCase<Either<Failure, AtmReportFilterModel>, UseCaseRequestModel> {
  AtmWiseReportRepo atmWiseReportRepo;
  AtmReportFilterUc({required this.atmWiseReportRepo});

  @override
  Future<Either<Failure, AtmReportFilterModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmWiseReportRepo.getFilterData(useCaseRequestModel: params);
    return response;
  }
}
