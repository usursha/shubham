import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_wise_report/domain/repositories/atm_wise_report_repo.dart';

class AtmReportDownloadUc extends UseCase<Either<Failure, String>, UseCaseRequestModel> {
  AtmWiseReportRepo atmWiseReportRepo;
  AtmReportDownloadUc({required this.atmWiseReportRepo});

  @override
  Future<Either<Failure, String>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmWiseReportRepo.downloadBase64(useCaseRequestModel: params);
    return response;
  }
}
