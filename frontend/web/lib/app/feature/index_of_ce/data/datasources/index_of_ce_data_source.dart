import 'dart:convert';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/index_of_ce/data/models/ce_atm_transaction_summary_model.dart';
import 'package:ops360/app/feature/index_of_ce/data/models/ce_mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_ce/data/models/index_of_ce_filters_model.dart';
import 'package:ops360/app/feature/index_of_ce/data/models/index_of_ce_response_model.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_atm_transaction_summary.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_filters.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_response.dart';

import '../../../index_of_atm/data/models/index_of_atm_list_model.dart';
import '../../domain/entities/ce_mtd_uptime.dart';
import '../../domain/entities/ce_summary.dart';
import '../../domain/entities/ce_up_down_count.dart';
import '../models/ce_summary_model.dart';
import '../models/ce_up_down_count_model.dart';

abstract class IndexOfCeDataSource {
  Future<RequestStatus<IndexOfCEIndexResponse>> getIndexOfCEs({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<List<String>>> getIndexOfCEsSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<String>> getTransactionLastUpdatedDateTime({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<IndexOfCEFilters>> getIndexOfCEFilters({
    required UseCaseRequestModel useCaseRequestModel,
  });

  //CE DETAILS PAGE

  Future<RequestStatus<CeDetaillsAtmListModel>> getCEATMList({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<List<String>>> getCEATMListSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<CEATMTransactionSummary>> getCEATMTransactionSummary({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<CeMtdUptime>> getCEWiseBankListMtdUptime({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<CEUpDownCount>> getCEMachineUpDownCount({
    required UseCaseRequestModel useCaseRequestModel,
  });

    Future<RequestStatus<CESummary>> getCESummary({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class IndexOfCeDataSourceImpl extends IndexOfCeDataSource {
  WebHttpClientManager webHttpClientManager;

  IndexOfCeDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<IndexOfCEIndexResponse>> getIndexOfCEs({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.indexOfCEIndex,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
        var res = IndexOfCEIndexResponseModel.fromJson(response.body);

        return RequestStatus<IndexOfCEIndexResponse>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<IndexOfCEIndexResponse>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<IndexOfCEIndexResponse>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<String>>> getIndexOfCEsSearchData({required UseCaseRequestModel useCaseRequestModel}) async {
    // try {
    var header = await ApiHeader.getHeader();
    APIResponseStatusModel response = await webHttpClientManager.postAPI(
      apiURL: ApiEndpoints.indexOfCEIndexSearchData,
      header: header,
      body: jsonEncode(useCaseRequestModel.body),
    );
    if (response.status == APIResponseStatusModel.success) {
      // print("response.body! ${response.body!}");
      var res = List<String>.from(response.body);

      return RequestStatus<List<String>>(
        RequestStatus.SUCCESS,
        null,
        res,
      );
    } else {
      return RequestStatus<List<String>>(
        RequestStatus.FAILURE,
        response.message,
        null,
      );
    }
    // } catch (e) {
    //   return RequestStatus<List<String>>(
    //     RequestStatus.FAILURE,
    //     "Error: ${e.toString()}",
    //     null,
    //   );
    // }
  }

  @override
  Future<RequestStatus<String>> getTransactionLastUpdatedDateTime({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.getTransactionLastUpdatedDateTime,
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
        var res = response.body['dateTime'];

        return RequestStatus<String>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<String>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<String>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<IndexOfCEFilters>> getIndexOfCEFilters({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.ceFilters,
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
        var res = IndexOfCEFiltersModel.fromJson(response.body);

        return RequestStatus<IndexOfCEFilters>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<IndexOfCEFilters>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<IndexOfCEFilters>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeDetaillsAtmListModel>> getCEATMList({required UseCaseRequestModel useCaseRequestModel}) async {
    // try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.ceATMList,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = CeDetaillsAtmListModel.fromJson(response.body);

        return RequestStatus<CeDetaillsAtmListModel>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<CeDetaillsAtmListModel>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    // } catch (e) {
    //   return RequestStatus<CeDetaillsAtmListModel>(
    //     RequestStatus.FAILURE,
    //     "Error: ${e.toString()}",
    //     null,
    //   );
    // }
  }

  @override
  Future<RequestStatus<List<String>>> getCEATMListSearchData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.ceATMListSearchData,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = List<String>.from(response.body);

        return RequestStatus<List<String>>(
          RequestStatus.SUCCESS,
          null,
          res,
        );
      } else {
        return RequestStatus<List<String>>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<List<String>>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CEATMTransactionSummary>> getCEATMTransactionSummary({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.ceATMTxnSummary,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = CEATMTransactionSummaryModel.fromJson(response.body);

        return RequestStatus<CEATMTransactionSummary>(
          RequestStatus.SUCCESS,
          null,
          res.toEntity(),
        );
      } else {
        return RequestStatus<CEATMTransactionSummary>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<CEATMTransactionSummary>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CEUpDownCount>> getCEMachineUpDownCount({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.ceMachineUpDownCount,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = CEUpDownCountModel.fromJson(response.body);

        return RequestStatus<CEUpDownCount>(
          RequestStatus.SUCCESS,
          null,
          res.toEntity(),
        );
      } else {
        return RequestStatus<CEUpDownCount>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<CEUpDownCount>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeMtdUptime>> getCEWiseBankListMtdUptime({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.ceWiseBankListMtdUptime,
        header: header,
        body: jsonEncode(useCaseRequestModel.body),
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = CEMtdUptimeModel.fromJson(response.body);

        return RequestStatus<CeMtdUptime>(
          RequestStatus.SUCCESS,
          null,
          res.toEntity(),
        );
      } else {
        return RequestStatus<CeMtdUptime>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<CeMtdUptime>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
  
  @override
  Future<RequestStatus<CESummary>> getCESummary({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: "${ApiEndpoints.ceSummary}/${useCaseRequestModel.query!['name']}",
        header: header,
      );
      if (response.status == APIResponseStatusModel.success) {
        var res = CESummaryModel.fromJson(response.body);

        return RequestStatus<CESummary>(
          RequestStatus.SUCCESS,
          null,
          res.toEntity(),
        );
      } else {
        return RequestStatus<CESummary>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<CESummary>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}
