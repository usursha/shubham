import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_data_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/repositories/ce_wise_report_repo.dart';

class CeWiseReportDataUc extends UseCase<Either<Failure, CeWiseReportDataEntity>, UseCaseRequestModel> {
  CeWiseReportRepo ceWiseReportRepo;
  CeWiseReportDataUc({required this.ceWiseReportRepo});

  @override
  Future<Either<Failure, CeWiseReportDataEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = ceWiseReportRepo.getReportData(useCaseRequestModel: params);
    return response;
  }
}
