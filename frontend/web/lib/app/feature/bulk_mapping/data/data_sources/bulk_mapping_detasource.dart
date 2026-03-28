import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bm_filter_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bulk_ce_user_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/exited_ce_details_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/un_mapped_atm_model.dart';

import '../../../../core/common/api_endpoints.dart';
import '../../../../core/common/api_header.dart';

abstract class BulkMappingDatasource {
  Future<RequestStatus<List<BulkCeUserDetailsModel>>> getAllCeUserList({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<List<UnMappedAtmModel>>> getAllUnMappedAtmList({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<List<UnMappedAtmModel>>> getAtmWithDistanceList({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<String>> bulkAssignAtm({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<List<ExitedCeDetailsModel>>> getExitedCeDetails({required UseCaseRequestModel useCaseRequestModel});
  Future<RequestStatus<BmFilterModel>> getFilterData({required UseCaseRequestModel useCaseRequestModel});
}

class BulkMappingDatasourceImpl extends BulkMappingDatasource {
  WebHttpClientManager webHttpClientManager;

  BulkMappingDatasourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<List<BulkCeUserDetailsModel>>> getAllCeUserList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.bulkMappingAllCeUserDetails;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("BulkMapping - getAllCeUserList response --- $apiResponse");

      return await ApiResponseWrapper<List<BulkCeUserDetailsModel>>(
        response: apiResponse,
        methodName: "BulkMapping - getAllCeUserList",
        decode: (res) => BulkCeUserDetailsModel.fromList(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('BulkMapping - getAllCeUserList Data Source  catch ${e.toString()}');
      }
      return RequestStatus<List<BulkCeUserDetailsModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<UnMappedAtmModel>>> getAllUnMappedAtmList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.bulkMappingUnMappedAtms;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("BulkMapping - getAllUnMappedAtmList response --- $apiResponse");

      return await ApiResponseWrapper<List<UnMappedAtmModel>>(
        response: apiResponse,
        methodName: "BulkMapping - getAllUnMappedAtmList",
        decode: (res) => UnMappedAtmModel.fromList(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('BulkMapping - getAllUnMappedAtmList Data Source  catch ${e.toString()}');
      }
      return RequestStatus<List<UnMappedAtmModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<UnMappedAtmModel>>> getAtmWithDistanceList({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.bulkMappingAtmDistance;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("BulkMapping - getAtmWithDistanceList response --- $apiResponse");

      return await ApiResponseWrapper<List<UnMappedAtmModel>>(
        response: apiResponse,
        methodName: "BulkMapping - getAtmWithDistanceList",
        decode: (res) => UnMappedAtmModel.fromList(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('BulkMapping - getAtmWithDistanceList Data Source  catch ${e.toString()}');
      }
      return RequestStatus<List<UnMappedAtmModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<String>> bulkAssignAtm({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.bulkMappingAtmAssign;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("BulkMapping - bulkAssignAtm response --- $apiResponse");

      return await ApiResponseWrapper<String>(
        response: apiResponse,
        methodName: "BulkMapping - bulkAssignAtm",
        decode: (res) => apiResponse.message ?? '',
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('BulkMapping - bulkAssignAtm Data Source  catch ${e.toString()}');
      }
      return RequestStatus<String>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<ExitedCeDetailsModel>>> getExitedCeDetails({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.tempCeLeaveListUrl;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(
        apiURL: apiURL,
        header: header,
        body: useCaseRequestModel.body,
      );

      print("BulkMapping - getExitedCeDetails response --- $apiResponse");

      return await ApiResponseWrapper<List<ExitedCeDetailsModel>>(
        response: apiResponse,
        methodName: "BulkMapping - getExitedCeDetails",
        decode: (res) => ExitedCeDetailsModel.fromList(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('BulkMapping - getExitedCeDetails Data Source  catch ${e.toString()}');
      }
      return RequestStatus<List<ExitedCeDetailsModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<BmFilterModel>> getFilterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      var apiURL = ApiEndpoints.bulkMappingFilterData;
      print("header--- $header");
      print("api--- $apiURL");

      APIResponseStatusModel apiResponse = await webHttpClientManager.postAPI(
        apiURL: apiURL,
        header: header,
        body: useCaseRequestModel.body,
      );

      print("BulkMapping - getFilterData response --- $apiResponse");

      return await ApiResponseWrapper<BmFilterModel>(
        response: apiResponse,
        methodName: "BulkMapping - getFilterData",
        decode: (res) => BmFilterModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('BulkMapping - getFilterData Data Source  catch ${e.toString()}');
      }
      return RequestStatus<BmFilterModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
