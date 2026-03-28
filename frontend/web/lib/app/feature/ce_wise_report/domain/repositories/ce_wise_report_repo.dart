import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_data_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_date_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_download_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_filter_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_search_entity.dart';

abstract class CeWiseReportRepo {
  Future<Either<Failure, CeWiseReportDataEntity>> getReportData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CeWiseReportFilterEntity>> filterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CeWiseReportDateEntity>> getReportDate({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, String>> getExportData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CeWiseReportSearchEntity>> getSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, CeWiseReportDownloadEntity>> downloadData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
