import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/atm_wise_report/data/models/atm_report_filter_model.dart';
import 'package:ops360/app/feature/atm_wise_report/data/models/atm_report_list_model.dart';

abstract class AtmWiseReportDataSource {
  Future<RequestStatus<List<String>>> getSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<AtmReportFilterModel>> getFilterData({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<AtmReportListModel>> getDataList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<String>> bulkDownload({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<String>> downloadBase64({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class AtmWiseReportDataSourceImpl extends AtmWiseReportDataSource {
  WebHttpClientManager webHttpClientManager;

  AtmWiseReportDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<List<String>>> getSearchData({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmReportSearchUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("ReportAtmWiseGetSearchData response --- $apiResponse");

      return await ApiResponseWrapper<List<String>>(
        response: apiResponse,
        methodName: "ReportAtmWiseGetSearchData",
        decode: (res) => res.whereType<String>().toList(),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
        log('ReportAtmWiseGetSearchData Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<List<String>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AtmReportFilterModel>> getFilterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmReportFilterUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("ReportAtmWise-Filter response --- $apiResponse");

      return await ApiResponseWrapper<AtmReportFilterModel>(
        response: apiResponse,
        methodName: "ReportAtmWise-Filter",
        decode: (res) => AtmReportFilterModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('ReportAtmWise-Filter Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<AtmReportFilterModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<AtmReportListModel>> getDataList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmReportListUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("ReportAtmWise-DataList response --- $apiResponse");

      return await ApiResponseWrapper<AtmReportListModel>(
        response: apiResponse,
        methodName: "ReportAtmWise-DataList",
        decode: (res) => AtmReportListModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('ReportAtmWise-DataList Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<AtmReportListModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<String>> bulkDownload({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmReportBulkDownloadUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body, query: useCaseRequestModel.query);

      print("ReportAtmWise-bulkDownload response --- $apiResponse");

      return await ApiResponseWrapper<String>(
        response: apiResponse,
        methodName: "ReportAtmWise-bulkDownload",
        decode: (res) => res,
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('ReportAtmWise-bulkDownload Data Source  catch ${e.toString()}');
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
  Future<RequestStatus<String>> downloadBase64({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.atmReportDownloadBase64Url;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("ReportAtmWise-bulkDownload response --- $apiResponse");

      return await ApiResponseWrapper<String>(
        response: apiResponse,
        methodName: "ReportAtmWise-bulkDownload",
        decode: (res) => res,
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('ReportAtmWise-bulkDownload Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<String>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
