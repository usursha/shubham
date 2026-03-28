import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/leader_board/data/models/leader_board_response.dart';
import 'package:ops360/app/feature/leader_board/data/models/month_model.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/leader_board_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/search_item_entity.dart';

import '../../../../core/common/api_endpoints.dart';
import '../../../../core/common/api_header.dart';
import '../../domain/entities/filter_data_entity.dart';
import '../../domain/entities/month_list_entity.dart';
import '../models/download_file_response.dart';
import '../models/filter_data_response.dart';
import '../models/search_items_response.dart';

abstract class LeaderBoardDatasource {
  Future<RequestStatus<MonthListEntity>> getMonthList();

  Future<RequestStatus<LeaderBoardEntity>> getLeaderBoardData({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<SearchItemEntity>> getSearchItemData({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<FilterDataEntity>> getFilterData({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<DownloadFileEntity>> getExcelData({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<DownloadFileEntity>> getCsvData({required UseCaseRequestModel useCaseRequestModel});
}

class LeaderBoardDatasourceImpl extends LeaderBoardDatasource {
  WebHttpClientManager webHttpClientManager;

  LeaderBoardDatasourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<MonthListEntity>> getMonthList() async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.monthListUrl}");

      APIResponseStatusModel response =
          await webHttpClientManager.getAPI(apiURL: ApiEndpoints.monthListUrl, header: header);
      //   print("getTotalTeamMembers response --- $response");
      List<MonthModel> data = monthModelFromJson(json.encode(response.body));
      //   print("monthList data loaded $data");
      return await ApiResponseWrapper<MonthListEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => MonthListEntity(monthModelList: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<MonthListEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<LeaderBoardEntity>> getLeaderBoardData(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.leaderBoardDataUrl}");
      debugPrint("useCaseModel ${useCaseRequestModel.body}");
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.leaderBoardDataUrl, header: header, body: useCaseRequestModel.body);
      // print("getLeaderBoardData response --- $response");
      LeaderBoardResponse data = leaderBoardResponseFromJson(json.encode(response.body));
      //  print("getLeaderBoardData response success $data");
      return await ApiResponseWrapper<LeaderBoardEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => LeaderBoardEntity(leaderBoardDataList: data.filterdata!, totalCount: data.totalcounts!),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<LeaderBoardEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<SearchItemEntity>> getSearchItemData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      //debugPrint("useCaseModel ${useCaseRequestModel.body}");
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.searchUrl, header: header, body: useCaseRequestModel.body);
      //  print("getLeaderBoardData response --- $response");
      List<SearchItemsResponse> data = searchItemsResponseFromJson(json.encode(response.body));
      // print("getLeaderBoardData response success $data");
      return await ApiResponseWrapper<SearchItemEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => SearchItemEntity(searchItemDataList: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<SearchItemEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<FilterDataEntity>> getFilterData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.leaderBoardFilterDataUrl, header: header, body: useCaseRequestModel.body);
      print("useCaseRequestModel.body ${useCaseRequestModel.body}");
      // print("getLeaderBoardData response --- $response");
      FilterDataResponse data = filterDataResponseFromJson(json.encode(response.body));
      // print("getLeaderBoardData response success $data");

      return await ApiResponseWrapper<FilterDataEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => FilterDataEntity(
            zoneList: data.zoneList,
            cityList: data.cityList,
            sortFilterList: data.sortFilterList,
            stateList: data.stateList,
            targetRange: data.targetRange),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<FilterDataEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<DownloadFileEntity>> getExcelData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.leaderBoardDownFileUrl, header: header, body: useCaseRequestModel.body);
      print("useCaseRequestModel.body ${useCaseRequestModel.body}");
      // print("getLeaderBoardData response --- $response");
      DownloadDocumentResponse data = downloadDocumentResponseFromJson(json.encode(response.body));
      // print("getLeaderBoardData response success $data");

      return await ApiResponseWrapper<DownloadFileEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => DownloadFileEntity(downloadData: data.message ?? ""),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<DownloadFileEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<DownloadFileEntity>> getCsvData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.leaderBoardDownloadScvFileUrl, header: header, body: useCaseRequestModel.body);
      print("useCaseRequestModel.body ${useCaseRequestModel.body}");
      // print("getLeaderBoardData response --- $response");
      DownloadDocumentResponse data = downloadDocumentResponseFromJson(json.encode(response.body));
      // print("getLeaderBoardData response success $data");

      return await ApiResponseWrapper<DownloadFileEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => DownloadFileEntity(downloadData: data.message ?? ""),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<DownloadFileEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
