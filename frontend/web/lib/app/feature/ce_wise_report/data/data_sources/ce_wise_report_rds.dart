import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_report_data_response_model.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_report_filter_response_model.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_report_search_response_model.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_resport_date_response_model.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_data_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_date_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_download_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_filter_entity.dart';
import 'package:ops360/app/feature/ce_wise_report/domain/entities/ce_wise_report_search_entity.dart';

abstract class CeWiseReportDataSource {
  Future<RequestStatus<CeWiseReportDataEntity>> getReportData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CeWiseReportDateEntity>> getReportDate({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CeWiseReportFilterEntity>> filterData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<String>> getExportData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CeWiseReportSearchEntity>> getSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<CeWiseReportDownloadEntity>> downloadData({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class CeWiseReportDataSourceImpl extends CeWiseReportDataSource {
  WebHttpClientManager webHttpClientManager;

  CeWiseReportDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<CeWiseReportDataEntity>> getReportData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.ceWiseReportDataUrl, header: header, body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        var res = ceWiseReportDataResponseModelFromJson(jsonEncode(response.body));
        CeWiseReportDataEntity data = CeWiseReportDataEntity(totalCount: res.totalCount, data: res.data);
        return RequestStatus<CeWiseReportDataEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CeWiseReportDataEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CeWiseReportDataEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeWiseReportSearchEntity>> getSearchData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.ceWiseReportSearchDataUrl, header: header, body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        var res = ceWiseReportSearchResponseModelFromJson(jsonEncode(response.body));
        CeWiseReportSearchEntity data = CeWiseReportSearchEntity(searchList: res);
        return RequestStatus<CeWiseReportSearchEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CeWiseReportSearchEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CeWiseReportSearchEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<String>> getExportData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          query: useCaseRequestModel.query, apiURL: ApiEndpoints.ceWiseExportUrl, header: header, body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        return RequestStatus<String>(
          RequestStatus.SUCCESS,
          null,
          response.body,
        );
      } else {
        return RequestStatus<String>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<String>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeWiseReportFilterEntity>> filterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      print("DS downloadData");

      APIResponseStatusModel response = await webHttpClientManager.getAPI(apiURL: ApiEndpoints.ceWiseReportFilterDataUrl, header: header);
      print("DS downloadData - ${useCaseRequestModel.body}");
      if (response.status == APIResponseStatusModel.success) {
        var res = ceWiseReportFilterResponseModelFromJson(jsonEncode(response.body));
        CeWiseReportFilterEntity data = CeWiseReportFilterEntity(
            userDetails: res.userDetails,
            uptimeRanges: res.uptimeRanges,
            uptimeachievedRanges: res.uptimeachievedRanges,
            txnachievedRanges: res.txnachievedRanges,
            txnRanges: res.txnRanges);
        return RequestStatus<CeWiseReportFilterEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CeWiseReportFilterEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CeWiseReportFilterEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeWiseReportDateEntity>> getReportDate({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.getAPI(apiURL: ApiEndpoints.ceWiseReportDateUrl, header: header);

      if (response.status == APIResponseStatusModel.success) {
        var res = ceWiseReportDateResponseModelFromJson(jsonEncode(response.body));
        CeWiseReportDateEntity data =
            CeWiseReportDateEntity(lastTxnUpdatedDate: res.lastTxnUpdatedDate, mtdUptimeUpdatedDate: res.mtdUptimeUpdatedDate);
        return RequestStatus<CeWiseReportDateEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CeWiseReportDateEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CeWiseReportDateEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeWiseReportDownloadEntity>> downloadData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.ceWiseReportDownloadDataUrl, header: header, body: useCaseRequestModel.body);

      if (response.status == APIResponseStatusModel.success) {
        CeWiseReportDownloadEntity data = CeWiseReportDownloadEntity(downloadLink: response.body);
        return RequestStatus<CeWiseReportDownloadEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<CeWiseReportDownloadEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CeWiseReportDownloadEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
