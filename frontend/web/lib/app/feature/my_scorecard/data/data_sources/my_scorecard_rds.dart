import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/common/api_header.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';

abstract class MyScorecardDataSource {
  Future<RequestStatus<TotalTeamMembers>> getTotalTeamMembers();
  Future<RequestStatus<ScoreCardFilter>> getFilterItems();
  Future<RequestStatus<List<UserIncentive>>> getListing({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class MyScorecardDataSourceImpl extends MyScorecardDataSource {
  WebHttpClientManager webHttpClientManager;

  MyScorecardDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<TotalTeamMembers>> getTotalTeamMembers() async {
    try {
      var header = await ApiHeader.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.totalTeamMember}");

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.totalTeamMember,
        header: header,
      );
      print("getTotalTeamMembers response --- $response");

      return await ApiResponseWrapper<TotalTeamMembers>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => TotalTeamMembers.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<TotalTeamMembers>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<ScoreCardFilter>> getFilterItems() async {
    try {
      var header = await ApiHeader.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.scorecardFilterData}");

      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.scorecardFilterData,
        header: header,
      );
      print("getFilterItems response --- $response");

      return await ApiResponseWrapper<ScoreCardFilter>(
        response: response,
        methodName: "getFilterItems",
        decode: (res) => ScoreCardFilter.fromJson(res as Map<String, dynamic>),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getFilterItems Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<ScoreCardFilter>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<UserIncentive>>> getListing({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.scorecardListing}");

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.scorecardListing, header: header, body: useCaseRequestModel.body);
      print("getListing response --- $response");

      return await ApiResponseWrapper<List<UserIncentive>>(
        response: response,
        methodName: "getListing",
        decode: (res) => UserIncentive.fromList(res['userIncentives']),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getListing Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<List<UserIncentive>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
