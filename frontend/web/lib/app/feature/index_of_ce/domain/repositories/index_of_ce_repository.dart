import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_atm_transaction_summary.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_mtd_uptime.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_summary.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_up_down_count.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_filters.dart';

import '../entities/index_of_ce_response.dart';

abstract class IndexOfCeRepository {
  Future<Either<Failure, IndexOfCEIndexResponse>> getIndexOfCEs({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, List<String>>> getIndexOfCEsSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, String>> getTransactionLastUpdatedDateTime({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, IndexOfCEFilters>> getIndexOfCEFilters({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CeDetaillsAtmListModel>> getCEATMList({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, List<String>>> getCEATMListSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CEATMTransactionSummary>> getCEATMTransactionSummary({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CeMtdUptime>> getCEWiseBankListMtdUptime({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CEUpDownCount>> getCEMachineUpDownCount({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, CESummary>> getCESummary({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
