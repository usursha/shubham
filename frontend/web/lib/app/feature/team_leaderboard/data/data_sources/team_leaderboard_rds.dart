import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/seach_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_filter_model.dart';
import 'package:ops360/app/feature/team_leaderboard/data/models/team_lb_list_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class TeamLBDataSource {
  Future<RequestStatus<SearchFilter>> getSearchFilterData();
  Future<RequestStatus<TeamLbFilter>> getFilterItems();
  Future<RequestStatus<List<TeamLBList>>> getListing({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class TeamLBDataSourceImpl extends TeamLBDataSource {
  WebHttpClientManager webHttpClientManager;

  TeamLBDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<SearchFilter>> getSearchFilterData() async {
    try {
      var header = await ApiHeader.getHeader();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var userName = prefs.getString(UserDetails.userName) ?? '';

      log("header--- $header");
      log("api--- ${ApiEndpoints.teamLBSearchData}/$userName");

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: "${ApiEndpoints.teamLBSearchData}/$userName",
        header: header,
      );
      log("Team Leaderboard getSearchFilterData response --- $response");

      return await ApiResponseWrapper<SearchFilter>(
        response: response,
        methodName: "Team Leaderboard getSearchFilterData",
        decode: (res) => SearchFilter.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('Team Leaderboard getSearchFilterData Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());
      return RequestStatus<SearchFilter>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<TeamLbFilter>> getFilterItems() async {
    try {
      var header = await ApiHeader.getHeader();

      log("header--- $header");
      log("api--- ${ApiEndpoints.teamLBFilterData}");

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.teamLBFilterData,
        header: header,
      );
      log("Team Leaderboard getFilterItems response --- $response");

      return await ApiResponseWrapper<TeamLbFilter>(
        response: response,
        methodName: "Team Leaderboard getFilterItems",
        decode: (res) => TeamLbFilter.fromJson(res as Map<String, dynamic>),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('Team Leaderboard getFilterItems Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());
      return RequestStatus<TeamLbFilter>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<TeamLBList>>> getListing({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      log("header--- $header");
      log("api--- ${ApiEndpoints.teamLBListing}");

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.teamLBListing, header: header, body: useCaseRequestModel.body);
      log("Team Leaderboard getListing response --- $response");

      return await ApiResponseWrapper<List<TeamLBList>>(
        response: response,
        methodName: "team-leaderboard-getListing",
        decode: (res) => TeamLBList.fromList(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('Team Leaderboard getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());
      return RequestStatus<List<TeamLBList>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
