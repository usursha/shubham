import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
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

abstract class IndexOfAtmRepo {
  Future<Either<Failure, IndexOfAtmListModel>> getAllATMList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, MtdUptimeModel>> getMTDUptimeChart();
  Future<Either<Failure, List<TicketRaisedModel>>> getTicketRaisedChart();
  Future<Either<Failure, MachinesModel>> getMachinesChart();
  Future<Either<Failure, IOATargetMtdModel>> getTargetMtdChart(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, CeCountModel>> getCeCount();
  Future<Either<Failure, IndexOfAtmFilterModel>> getFilterData();

  Future<Either<Failure, DownloadFileEntity>> getExcelData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, DownloadFileEntity>> getCsvData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, List<IoaSearchModel>>> getSearchList({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
