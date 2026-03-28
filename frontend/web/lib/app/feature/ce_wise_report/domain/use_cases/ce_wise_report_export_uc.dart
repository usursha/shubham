import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/repositories/ce_wise_report_repo.dart';

class CeWiseReportExportUc extends UseCase<Either<Failure, String>, UseCaseRequestModel> {
  CeWiseReportRepo ceWiseReportRepo;
  CeWiseReportExportUc({required this.ceWiseReportRepo});

  @override
  Future<Either<Failure, String>> call({
    required UseCaseRequestModel params,
  }) {
    var response = ceWiseReportRepo.getExportData(useCaseRequestModel: params);
    return response;
  }
}
