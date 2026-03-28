import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/packages/sampati/data/network/sampati_api_end_points.dart';
import 'package:ceworkflow/packages/sampati/data/network/sampati_base_api_service.dart';
import 'package:ceworkflow/packages/sampati/data/network/sampati_network_api_service.dart';
import 'package:flutter/cupertino.dart';

class SampatiRepo {
  final BaseApiService _apiSampattiService = SampatiNetworkApiService();

  Future<Map<String, dynamic>> getLoginTokensampatiData(
      userName, password) async {
    try {

      final Map<String, String> body = {
        "userId": userName,
        "password": userName,
        "sessionID": "4456",
        "requestTimestamp": "2023-05-25 17:24:44",
        "requestType": "GetToken"
      };


      final response =
          await _apiSampattiService.postResponse(ApiEndPoints().LOGIN_URL, body);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getLoginTokensampatiData catch error $e");
      rethrow;
    }
  }




//sampati_user_id
  Future<Map<String, dynamic>> getSampatiDashboardData(userName) async {
    try {
      debugPrint("samptti called 1");
      String sampati_token =
          await SharedPrefUtils.getString('sampati_token') ?? '';
      debugPrint("samptti called 2${sampati_token}");

      Map<String, String> body = {
        "userId": userName,
        "token": sampati_token,
        "sessionID": "4456",
        "requestTimestamp": "2023-05-25 17:24:44",
        "requestType": "GetDashbordData"
      };
      debugPrint("sampatti body ${body}");
      final response = await _apiSampattiService.postResponse(ApiEndPoints().DASH_URL, body);
      debugPrint("sampatti dashboard response${response}");
      return response;
    } catch (e,st) {
      ExceptionHandler().exceptionLog(msg: "getSampatiDashboardData catch error $st");

      rethrow;
    }
  }

  //sampati_user_id
  Future<Map<String, dynamic>> getSampatiLastModifiedDateData(userName) async {
    try {
      String sampati_token =
          await SharedPrefUtils.getString('sampati_token') ?? '';


      final response = await _apiSampattiService
          .postResponse(ApiEndPoints().Last_Modified_Date_URL, {
        "userId": userName,
        "token": sampati_token,
        "sessionID": "4456",
        "requestTimestamp": "2023-05-25 17:24:44",
        "requestType": "GetDashbordData"
      });

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getSampatiLastModifiedDateData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getTargetMtdAssignedAtmData(userName) async {
    try {
      String sampati_token = await SharedPrefUtils.getString('sampati_token') ?? '';

      final response = await _apiSampattiService
          .postResponse(ApiEndPoints().Target_Mtd_Assigned_Atm_URL, {
        "userId": userName,
        "token": sampati_token,
        "requestType": "GetAllAssignedATMDetails",
        "requestTimeStamp": "2023-05-25 10:56:35",
        "sessionId": "3567"
      });

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtmData catch error $e");
      rethrow;
    }
  }



  Future<Map<String, dynamic>> getTargetMtdAssignedAtmUptimeData(
      userName) async {
    try {
      String sampati_token =
          await SharedPrefUtils.getString('sampati_token') ?? '';

      final response = await _apiSampattiService
          .postResponse(ApiEndPoints().Target_Mtd_Assigned_Atm_UPTIME_URL, {
        "userId": userName,
        "token": sampati_token,
        "requestType": "GetDownATMData",
        "requestTimeStamp": "2023-05-25 10:56:35",
        "sessionId": "3567"
      });

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtmUptimeData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getTargetMtdAssignedAtmTransactionData(
      userName) async {
    try {
      String sampati_token =
          await SharedPrefUtils.getString('sampati_token') ?? '';

      final response = await _apiSampattiService.postResponse(
          ApiEndPoints().Target_Mtd_Assigned_Atm_TRANSACTION_URL, {
        "userId": userName,
        "token": sampati_token,
        "requestType": "GetTransactionDipAtmData",
        "requestTimeStamp": "2023-05-25 10:56:35",
        "sessionId": "3567"
      });

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtmTransactionData catch error $e");

      rethrow;
    }
  }
}
