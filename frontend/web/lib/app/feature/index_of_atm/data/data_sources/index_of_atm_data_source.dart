import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:http/http.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/View/Auth/onboarding/controllers/user_verification_controller.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ce_count_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_filter_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_search_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/machines_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/bank_data_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/mtd_uptime_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ticket_raised_model.dart';
import 'package:ops360/app/feature/leader_board/data/models/download_file_response.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';

abstract class IndexOfAtmDataSource {
  Future<RequestStatus<IndexOfAtmListModel>> getAllATMList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<MtdUptimeModel>> getMTDUptimeChart();
  Future<RequestStatus<List<TicketRaisedModel>>> getTicketRaisedChart();
  Future<RequestStatus<MachinesModel>> getMachinesChart();
  Future<RequestStatus<IOATargetMtdModel>> getTargetMtdChart(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<CeCountModel>> getCeCount();
  Future<RequestStatus<IndexOfAtmFilterModel>> getFilterData();
  Future<RequestStatus<DownloadFileEntity>> getExcelData(
      {required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<DownloadFileEntity>> getCsvData(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<List<IoaSearchModel>>> getSearchList(
      {required UseCaseRequestModel useCaseRequestModel});
}

class IndexOfAtmDataSourceImpl extends IndexOfAtmDataSource {
  WebHttpClientManager webHttpClientManager;

  IndexOfAtmDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<IndexOfAtmListModel>> getAllATMList({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.indexOfAtmListUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(
          apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("IndexOfAtmGetAllATMDetails response --- $apiResponse");

      return await ApiResponseWrapper<IndexOfAtmListModel>(
        response: apiResponse,
        methodName: "IndexOfAtmGetAllATMDetails",
        decode: (res) => IndexOfAtmListModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfAtmGetAllATMDetails Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<IndexOfAtmListModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<MtdUptimeModel>> getMTDUptimeChart() async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.indexOfAtmMtdUptime;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("IndexOfAtmGetMTDUptimeChart response --- $apiResponse");

      return await ApiResponseWrapper<MtdUptimeModel>(
        response: apiResponse,
        methodName: "IndexOfAtmGetMTDUptimeChart",
        decode: (res) => MtdUptimeModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfAtmGetMTDUptimeChart Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<MtdUptimeModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<MachinesModel>> getMachinesChart() async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.indexOfAtmMachines;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("getMachinesChart response --- $apiResponse");

      return await ApiResponseWrapper<MachinesModel>(
        response: apiResponse,
        methodName: "IndexOfAtmGetMachinesChart",
        decode: (res) => MachinesModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfAtmGetAllATMDetails Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<MachinesModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<TicketRaisedModel>>> getTicketRaisedChart() async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.indexOfAtmTicketRaised;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("IndexOfAtmGetTicketRaisedChart response --- $apiResponse");

      return await ApiResponseWrapper<List<TicketRaisedModel>>(
        response: apiResponse,
        methodName: "IndexOfAtmGetTicketRaisedChart",
        decode: (res) => TicketRaisedModel.fromList(res['data']),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfAtmGetMTDUptimeChart Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<List<TicketRaisedModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<IOATargetMtdModel>> getTargetMtdChart({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.indexOfAtmTargetMtd;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(
          apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("getTargetMtdChart response --- $apiResponse");

      return await ApiResponseWrapper<IOATargetMtdModel>(
        response: apiResponse,
        methodName: "getTargetMtdChart",
        decode: (res) => IOATargetMtdModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTargetMtdChart Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<IOATargetMtdModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<CeCountModel>> getCeCount() async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.indexOfAtmCmCountUrl;
      print("header--- $header");
      print("api--- $apiURL");

      Response response = await webHttpClientManager.getAPI(
          apiURL: apiURL, header: header, includeResponseHandler: false);

      var apiResponse = APIResponseStatusModel(
          status: APIResponseStatusModel.success,
          message: 'Success',
          body: response.body);

      print("getCeCount response $response --- $apiResponse");

      return await ApiResponseWrapper<CeCountModel>(
        response: apiResponse,
        methodName: "getCmCount",
        decode: (res) =>
            CeCountModel.fromJson(json.decode(res)['numberOfCeDto']),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getCmCount Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<CeCountModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<IndexOfAtmFilterModel>> getFilterData() async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.indexOfAtmFilterDataUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("IndexOfAtmGetFilterData response --- $apiResponse");

      return await ApiResponseWrapper<IndexOfAtmFilterModel>(
        response: apiResponse,
        methodName: "IndexOfAtmGetFilterData",
        decode: (res) => IndexOfAtmFilterModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfGetFilterData Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<IndexOfAtmFilterModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<DownloadFileEntity>> getExcelData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL =
          "${ApiEndpoints.indexOfAtmDownloadExcelUrl}/${useCaseRequestModel.body}";
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("IndexOfAtmGetExcelData response --- $apiResponse");

      // APIResponseStatusModel response =
      //     await webHttpClientManager.getAPI(apiURL: ApiEndpoints.leaderBoardDownFileUrl, header: header);
      //
      // DownloadDocumentResponse data = downloadDocumentResponseFromJson(json.encode(response.body));

      return await ApiResponseWrapper<DownloadFileEntity>(
        response: apiResponse,
        methodName: "IndexOfAtmGetExcelData",
        decode: (res) => DownloadFileEntity(downloadData: res ?? ""),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfAtmGetExcelData Data Source  catch ${e.toString()}');
      }
      return RequestStatus<DownloadFileEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<DownloadFileEntity>> getCsvData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL =
          "${ApiEndpoints.indexOfAtmDownloadCsvUrl}/${useCaseRequestModel.body}";
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.getAPI(
        apiURL: apiURL,
        header: header,
      );

      print("IndexOfAtmGetCSVData response --- $apiResponse");

      // APIResponseStatusModel response =
      //     await webHttpClientManager.getAPI(apiURL: ApiEndpoints.leaderBoardDownloadScvFileUrl, header: header);
      //
      // DownloadDocumentResponse data = downloadDocumentResponseFromJson(json.encode(response.body));

      return await ApiResponseWrapper<DownloadFileEntity>(
        response: apiResponse,
        methodName: "IndexOfAtmGetCSVData",
        decode: (res) => DownloadFileEntity(downloadData: res ?? ""),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfAtmGetCSVData Data Source  catch ${e.toString()}');
      }
      return RequestStatus<DownloadFileEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<IoaSearchModel>>> getSearchList(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.indexOfAtmSearchListUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(
          apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("IndexOfAtmGetSearchList response --- $apiResponse");

      return await ApiResponseWrapper<List<IoaSearchModel>>(
        response: apiResponse,
        methodName: "IndexOfAtmGetSearchList",
        decode: (res) => IoaSearchModel.fromList(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('IndexOfAtmGetSearchList Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<List<IoaSearchModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
