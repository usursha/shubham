import 'dart:convert';
import 'dart:developer';

import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/remote/network/api.end.points.dart';
import 'package:ceworkflow/app/data/remote/network/base.api.service.dart';
import 'package:ceworkflow/app/data/remote/network/network.api.service.dart';
import 'package:ceworkflow/app/models/dashboard_models/start_travel_request.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreenRepo {
  final BaseApiService _apiService = NetworkApiService();

  Future<Map<String, dynamic>> getHomeScreenData(ref) async {
    try {
      final response =
          await _apiService.getResponse(ApiEndPoints().Home_screen_URL, ref);
      debugPrint("home screen response ${response}");

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getHomeScreenData error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAllMachinesData(ref, String userName) async {
    try {
      final Map<String, String> body = {
        "username": userName,
      };

      final response = await _apiService.postResponse(ApiEndPoints().All_Machines_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getHomeScreenData error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getLoginTokensampatiProdData(
      userName,ref) async {
    try {

      final Map<String, String> body = {
        "username": userName,
      };
      final response =
      await _apiService.postResponse(ApiEndPoints().LOGIN_PROD_URL, body,ref, false);
      debugPrint("sampatti response url${response}");
      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getLoginTokensampatiData catch error $e");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> updateWIPWorkModeData({required String atmId, required String ticketNo, required String workMode,required WidgetRef ref}) async {
    try {

      final Map<String, String> body = {
        "atmId": atmId,
        "ticketNo": ticketNo,
        "workMode": workMode
      };
      final response =
      await _apiService.postResponse(ApiEndPoints().Update_Work_Mode_URL, body,ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "updateWIPWorkModeData catch error $e");
      rethrow;
    }
  }


  Future<Map<String, dynamic>> getTaskSummeryFilterData({required WidgetRef ref}) async {
    try {
      final response =
      await _apiService.getResponse(ApiEndPoints().Task_Summery_Filter_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getHomeScreenData error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getTravelStatusData(ref) async {
    try {
      final response =
          await _apiService.getResponse(ApiEndPoints().Travel_Status_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTravelStatusData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> checkTicketClosureData(ref, body) async {
    try {
      final response = await _apiService.postResponse(ApiEndPoints().Check_Ticket_Closure_URL,body,ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTravelStatusData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getGlobalTravelStatusData(ref) async {
    try {
      final response = await _apiService.getResponse(
          ApiEndPoints().Global_Travel_Status_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getGlobalTravelStatusData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUpdateTicketDownTimeData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(ApiEndPoints().Update_ticket_Down_Call_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUpdateTicketDownTimeData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> postVendorMatrixKnowlarityCallData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_ticket_Vendor_Matrix_Knowlarity_Call_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "postVendorMatrixKnowlarityCallData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> postCommonKnowlarityCallData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Common_Knowlarity_Call_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "postCommonKnowlarityCallData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> postHPYMatrixKnowlarityCallData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_ticket_HPY_Matrix_Knowlarity_Call_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "postVendorMatrixKnowlarityCallData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUpdateTicketCashIndentDetailsData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_ticket_Cash_Indent_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUpdateTicketCashIndentDetailsData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUpdateTicketAtmHistoryData(
      Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_ticket_ATM_History_Down_Call_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUpdateTicketAtmHistoryData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUTRemarkSubCallTypeData(ref,body) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_ticket_Remark_Owner_URL,body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTRemarkOwnerData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUTRemarkBoardCategoryData(ref,body) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_ticket_Remark_Broad_Category_URL,body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTRemarkBoardCategoryData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUTRemarkCustomerData(
      Map<String, dynamic> jsonBody, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_ticket_Remark_customer_URL, jsonBody, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTRemarkCustomerData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUTHpyMatrixData(
      Map<String, dynamic> jsonBody, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_Ticket_Hpy_Matrix_URL, jsonBody, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTHpyMatrixData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUTVendorMatrixData(
      Map<String, dynamic> jsonBody, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_Ticket_Vendor_Matrix_URL, jsonBody, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTVendorMatrixData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getPrompteData(
      Map<String, dynamic> jsonBody, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Update_Ticket_Prompte_URL, jsonBody, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getPrompteData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> getTargetMtdAssignedAtmData(ref) async {
    try {
      final response = await _apiService.getResponse(
          ApiEndPoints().Target_Mtd_Assigned_Atm_URL, ref);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtmData catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> addStartTravelRepo(
      StartTravelRequest startTravelRequest, ref) async {
    try {
      Map<String, dynamic> body = startTravelRequestToJson(startTravelRequest);

      final response = await _apiService.postResponse(
          ApiEndPoints().Down_Call_Start_Travel_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "addStartTravelRepo catch error $e");

      rethrow;
    }
  }

  Future<Map<String, dynamic>> addRemarkRepo(
      Map<String, dynamic> jsonBody, ref) async {
    try {
      print("Add Remark jsonBody $jsonBody");
      final response = await _apiService.postResponse(
          ApiEndPoints().ADD_Remark_URL, jsonBody, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "addRemarkRepo catch error $e");

      rethrow;
    }
  }

  getRemarkHistoryData(Map<String, dynamic> body, ref) async {
    try {
      final response = await _apiService.postResponse(
          ApiEndPoints().Remark_History_URL, body, ref, false);

      return response;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getRemarkHistoryData catch error $e");

      rethrow;
    }
  }
}
