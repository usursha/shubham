import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/dashbboard/data/models/machine_data_response.dart';
import 'package:ops360/app/feature/dashbboard/data/models/mtd_uptime_response.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/dashboard_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/machines_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/ticket_reaised_enity.dart';

import '../../../../core/common/api_endpoints.dart';
import '../../../../core/common/api_header.dart';


abstract class CeDetailsDatasource {

  Future<RequestStatus<DashboardEntity>> getMtdUptimeData({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<MachinesEntity>> getMachines();

}

class CeDetailsDatasourceImpl extends CeDetailsDatasource {
  WebHttpClientManager webHttpClientManager;

  CeDetailsDatasourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<DashboardEntity>> getMtdUptimeData({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.monthListUrl}");

      APIResponseStatusModel response =
      await webHttpClientManager.getAPI(apiURL: ApiEndpoints.cMWiseBankListMtdUptime, header: header);
      print("getTotalTeamMembers response --- $response");
      MtdUptimeResponse data = mtdUptimeResponseFromJson(json.encode(response.body));
      print("machines data loaded $data");
      return await ApiResponseWrapper<DashboardEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => DashboardEntity(mtdUptimeResponse: data.cmWiseBankList),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<DashboardEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<MachinesEntity>> getMachines() async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.monthListUrl}");

      APIResponseStatusModel response =
      await webHttpClientManager.getAPI(apiURL: ApiEndpoints.activeMachine, header: header);
      print("getMachines response --- $response");
      MachinesDataResponse data = machinesDataResponseFromJson(json.encode(response.body));
      print("machines data loaded $data");
      return await ApiResponseWrapper<MachinesEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => MachinesEntity(machinesResponse: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<MachinesEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }


}
