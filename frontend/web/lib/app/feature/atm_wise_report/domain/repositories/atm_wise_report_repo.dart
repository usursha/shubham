import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/atm_wise_report/data/models/atm_report_filter_model.dart';
import 'package:ops360/app/feature/atm_wise_report/data/models/atm_report_list_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ce_count_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_filter_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_search_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/machines_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/bank_data_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';

abstract class AtmWiseReportRepo {
  Future<Either<Failure, List<String>>> getSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, AtmReportFilterModel>> getFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, AtmReportListModel>> getDataList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, String>> bulkDownloadUrl({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, String>> downloadBase64({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
