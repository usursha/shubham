import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/api_response/api_response.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/app/feature/dashbboard/data/models/machine_data_response.dart';
import 'package:ops360/app/feature/dashbboard/data/models/mtd_uptime_response.dart';
import 'package:ops360/app/feature/dashbboard/data/models/tickets_data_response.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/cm_synopsis_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/dashboard_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/machines_entity.dart';
import 'package:ops360/app/feature/dashbboard/domain/entitys/ticket_reaised_enity.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';

import '../../../../core/common/api_endpoints.dart';
import '../../../../core/common/api_header.dart';
import '../models/cm_synopsis_response.dart';

abstract class DashBoardDatasource {
  Future<RequestStatus<DashboardEntity>> getMtdUptimeData({required UseCaseRequestModel useCaseRequestModel});

  Future<RequestStatus<TicketRaisedEntity>> getTicketRaisedData();

  Future<RequestStatus<MachinesEntity>> getMachines();

  Future<RequestStatus<CmSynopsisEntity>> getCmSynopsis();
  Future<RequestStatus<IOATargetMtdModel>> getTargetMtdChart({required UseCaseRequestModel useCaseRequestModel});
}

class DashBoardDatasourceImpl extends DashBoardDatasource {
  WebHttpClientManager webHttpClientManager;

  DashBoardDatasourceImpl({required this.webHttpClientManager});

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
  Future<RequestStatus<TicketRaisedEntity>> getTicketRaisedData() async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.monthListUrl}");

      APIResponseStatusModel response =
          await webHttpClientManager.getAPI(apiURL: ApiEndpoints.ticketRaised, header: header);
      //   print("getTotalTeamMembers response --- $response");
      TicketsDataResponse data = ticketsDataResponseFromJson(json.encode(response.body));
      print("ticket raised  data loaded ${data.toJson()}");
      return await ApiResponseWrapper<TicketRaisedEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => TicketRaisedEntity(ticketDataResponse: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('ticket raised Data Source  catch ${e.toString()}');
      }
      return RequestStatus<TicketRaisedEntity>(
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

  @override
  Future<RequestStatus<CmSynopsisEntity>> getCmSynopsis() async {
    try {
      var header = await ApiHeader.getHeader();

      // debugPrint("header--- $header");
      // print("api--- ${ApiEndpoints.monthListUrl}");

      APIResponseStatusModel response =
          await webHttpClientManager.getAPI(apiURL: ApiEndpoints.cmSynopsisUrl, header: header);
      print("getMachines response --- $response");
      List<CmSynopsisResponse> data = cmSynopsisResponseFromJson(json.encode(response.body));
      print("machines data loaded $data");
      return await ApiResponseWrapper<CmSynopsisEntity>(
        response: response,
        methodName: "getTotalTeamMembers",
        decode: (res) => CmSynopsisEntity(cmSynopsisRes: data),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTotalTeamMembers Data Source  catch ${e.toString()}');
      }
      return RequestStatus<CmSynopsisEntity>(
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

      APIResponseStatusModel apiResponse =
          await webHttpClientManager.postAPI(apiURL: apiURL, header: header, body: useCaseRequestModel.body);

      print("getTargetMtdChart-Dashboard response --- $apiResponse");

      return await ApiResponseWrapper<IOATargetMtdModel>(
        response: apiResponse,
        methodName: "getTargetMtdChart-Dashboard",
        decode: (res) => IOATargetMtdModel.fromJson(res),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        log("$st");
        log('getTargetMtdChart-Dashboard Data Source  catch ${e.toString()}');
      }
      LogOutOn401().logOutOn401(e.toString());

      return RequestStatus<IOATargetMtdModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
