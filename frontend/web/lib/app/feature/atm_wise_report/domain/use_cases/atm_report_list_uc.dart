import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_wise_report/data/models/atm_report_list_model.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/repositories/atm_wise_report_repo.dart';

class AtmReportListUc extends UseCase<Either<Failure, AtmReportListModel>, UseCaseRequestModel> {
  AtmWiseReportRepo atmWiseReportRepo;
  AtmReportListUc({required this.atmWiseReportRepo});

  @override
  Future<Either<Failure, AtmReportListModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmWiseReportRepo.getDataList(useCaseRequestModel: params);
    return response;
  }
}
