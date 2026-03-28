import 'dart:convert';
import 'dart:core';
import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get_it/get_it.dart';
import 'package:ops360/Data/Remote/Network/retrofit/interceptor/refreshTokenInterceptor.dart';
import 'package:ops360/View/CM/model/Reports_request_model.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_event.dart';
import 'package:ops360/models/get_all_flagged_ticket.dart';
import 'package:ops360/models/ticket_allocation_details_model.dart';

import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/View/Auth/onboarding/ui/pages/sign_in_page.dart';
import 'package:ops360/models/smapti_deatils_model.dart';
import 'api_client.dart';
import 'interceptor/AuthInterceptor.dart';

class LoginCall {
  static Future<String?> apiCall({
    String userName = '',
    String password = '',
    String token = '',
  }) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      final client = ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            // baseUrl: service,
            contentType: "application/json",
            headers: {},
          ),
        ),
      );
      Map<String, String> requestBody = {"username": userName, "password": password, "token": token};
      print("login body ${requestBody.toString()}");

      final response = await client.login(requestBody);
      return response;
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  ///RefreshTokenApiCall
  static Future<String?> refreshAuthTokenApiCall({
    required String refreshToken,
  }) async {
    try {
      Map<String, String> requestBody = {
        "refreshToken": refreshToken,
      };
      print("refreshToken body ${requestBody.toString()}");
      return await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([RefreshAuthTokenInterceptor()]),
      ).refreshAuthToken(requestBody);
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class LogoutCall {
  static Future<String?> logOutCall(String refreshToken) async {
    try {
      Map<String, String> requestBody = {
        "refreshToken": refreshToken,
      };
      print("logout body ${requestBody.toString()}");

      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).logOut(requestBody);
      return response;
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  // ///RefreshTokenApiCall
  // static Future<String?> refreshAuthTokenApiCall({
  //   required String refreshToken,
  // }) async {
  //   try {
  //     Map<String, String> requestBody = {
  //       "refreshToken": refreshToken,
  //     };
  //     print("refreshToken body ${requestBody.toString()}");
  //     return await ApiClient(
  //       Dio(
  //         BaseOptions(
  //           baseUrl: ApiEndpoints.baseUrl,
  //           contentType: "application/json",
  //           headers: {},
  //         ),
  //       )..interceptors.addAll([RefreshAuthTokenInterceptor()]),
  //     ).refreshAuthToken(requestBody);
  //   } catch (e) {
  //     print('Error $e');
  //     LogOutOn401().logOutOn401(e.toString());
  //     return null;
  //   }
  //}
}

class GetDashBoardData {
  static Future<String?> apiCall() async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getDashBoardData();
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  ///fetchDashBoardStatus
  static Future<String?> fetchDashBoardStatus() async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.fetchApiStatus();
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  ///CMSynopsisDetails Api
  static Future<String> getCmSynopsisDetailsApiCall() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getCmSynopsisDetails();
      //developer.log('getCmSynopsisDetailsApiCall response-----> $response');
      return response!;
    } catch (e) {
      LogOutOn401().logOutOn401(e.toString());
      //developer.log('getCmSynopsisDetailsApiCall Error $e');
      rethrow; // Rethrow the error to maintain the expected return type
    }
  }

  ///Active Machine Graph Api
  static Future<String> getActiveMachineApiCall() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getActiveMachineGraphData();
      //developer.log('getCmSynopsisDetailsApiCall response-----> $response');
      return response.toString();
    } catch (e) {
      LogOutOn401().logOutOn401(e.toString());
      //developer.log('getCmSynopsisDetailsApiCall Error $e');
      rethrow; // Rethrow the error to maintain the expected return type
    }
  }

  ///CurrentUpTime
  static Future<String> getCurrentUpTimeApiCall() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getCurrentUpTimeGraphData();
      //developer.log('getCmSynopsisDetailsApiCall response-----> $response');
      return response.toString();
    } catch (e) {
      LogOutOn401().logOutOn401(e.toString());
      //developer.log('getCmSynopsisDetailsApiCall Error $e');
      rethrow; // Rethrow the error to maintain the expected return type
    }
  }

  ///Get Sampati Date
  static Future<String> getSamptiTransactionDate() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getSampatiTrasactionDate();
      return response.toString();
    } catch (e) {
      LogOutOn401().logOutOn401(e.toString());
      rethrow; // Rethrow the error to maintain the expected return type
    }
  }

  static Future<String> getSamptiUptimetrend(Map<String, dynamic> requestBody) async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getSampatiUptimeTrend(requestBody);
      return response.toString();
    } catch (e) {
      LogOutOn401().logOutOn401(e.toString());
      rethrow; // Rethrow the error to maintain the expected return type
    }
  }

  static Future<String> getActiveMachineForCeApiCall(String userName) async {
    try {
      var requestBody = {"username": userName};
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getMachinesCountForCes(requestBody);
      //developer.log('getCmSynopsisDetailsApiCall response-----> $response');
      return response.toString();
    } catch (e) {
      LogOutOn401().logOutOn401(e.toString());
      //developer.log('getCmSynopsisDetailsApiCall Error $e');
      rethrow; // Rethrow the error to maintain the expected return type
    }
  }

  static Future<String> getNoOfCesTimeApiCall() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getNumberOfCesGraphData();
      //developer.log('getCmSynopsisDetailsApiCall response-----> $response');
      return response.toString();
    } catch (e) {
      LogOutOn401().logOutOn401(e.toString());
      //developer.log('getCmSynopsisDetailsApiCall Error $e');
      rethrow; // Rethrow the error to maintain the expected return type
    }
  }
}

class CmDashBoardCount {
  static Future<String?> apiCall() async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCmDashBoardCount();
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class RaisedTicket {
  static Future<String?> apiCall() async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getRaisedTicketData();
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  ///getCeAllTicketDetailsApiCall
  static Future<String> getCeAllTicketDetailsAllApiCall() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getCeAllTicketDetailsAll();
      //log('getCeOpenTicketDetailsAllApiCall response-----> $response');
      return response!;
    } catch (e) {
      LogOutOn401().logOutOn401(e.toString());
      rethrow;
    }
  }

  ///getnticketsHostoryApiCall
  static Future<String> getnticketsHostoryApiCall({
    String atmid = '',
    int nticket = 0,
  }) async {
    try {
      Map<String, dynamic> requestBody = {
        "atmid": atmid,
        "nticket": nticket,
      };
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getNTicketsHistory(requestBody);
      //log('getCeOpenTicketDetailsAllApiCall response-----> $response');
      return response!;
    } catch (e) {
      log('getnticketsHostoryApiCall Error $e');
      LogOutOn401().logOutOn401(e.toString());
      rethrow;
    }
  }

  ///getCeOpenTicketDetailsApiCall
  static Future<String> getCeOpenTicketDetailsAllApiCall() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getCeAllTicketDetailsAll();
      //log('getCeOpenTicketDetailsAllApiCall response-----> $response');
      return response!;
    } catch (e) {
      log('getCeOpenTicketDetailsAllApiCall Error $e');
      LogOutOn401().logOutOn401(e.toString());
      rethrow;
    }
  }

  ///getAllAtmUpAndDown
  static Future<String> getAllAtmUpAndDownAPICall() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getAllAtmUpAndDown();
      //log('getCeOpenTicketDetailsAllApiCall response-----> $response');
      return response!;
    } catch (e) {
      log('getAllAtmUpAndDownAPICall Error $e');
      LogOutOn401().logOutOn401(e.toString());
      rethrow;
    }
  }

  ///getAllTicketCountDataApiCall
  static Future<String> getAllTicketCountDataApiCall() async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getAllTicketCountData();
      return response.toString();
    } catch (e) {
      log('getAllTicketCountDataApiCall Error $e');
      LogOutOn401().logOutOn401(e.toString());
      rethrow;
    }
  }
}

class RaisedTicketRejectectionReason {
  static Future<String?> apiCall() async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getRaisedTicketRejectectionReason();
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class ApproveTicket {
  static Future<String?> apiCall({required Map<String, dynamic> requestBody}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );

      print('ApproveTicket requestBody $requestBody');
      final response = await client.approveTicket(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class RejectTicket {
  static Future<String?> apiCall({required Map<String, String?> requestBody}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      print('RejectTicket requestBody $requestBody');
      final response = await client.rejectTicket(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class BreakDownTicketList {
  static Future<String?> apiCall({
    required String ceUserName,
  }) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getTicketsOfCEs(ceUserName);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<String?> cmWiseTicket({required String cmUserName, required int index}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getTicketsOfCm(cmUserName, index);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class BreakDownTicketData {
  static Future<dynamic> ticketCreationDetails({required Map<String, dynamic> requestBody}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getTicketCreationDetails(requestBody);
      print('response ticket creation details -----> $response');
      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> transactionTarget({required Map<String, dynamic> requestBody}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getTransactionTarget(requestBody);
      print('response ticket creation details -----> $response');
      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<String?> apiCall({required Map<String, String?> requestBody}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getBreakTicketData(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<String?> getTicketETAUpdateDocuments({required Map<String, String?> requestBody}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getTicketETAUpdateDocuments(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<TicketAllocationDetailsResponseModel?> ticketAllocationDetails(
      {required Map<String, dynamic> requestBody}) async {
    try {
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.ticketAllocationDetails(requestBody);
      print('response-----> $response');
      return ticketAllocationDetailsResponseModelFromJson(jsonEncode(response));
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<SmaptiDetailsModel?> smaptiDetails({required Map<String, dynamic> requestBody}) async {
    try {
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.smaptiMtdUptime(requestBody);
      print('response-----> $response');
      return smaptiDetailsModelFromJson(jsonEncode(response));
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<AllFlaggedTickeModel?> flaggedTicket({required Map<String, dynamic> requestBody}) async {
    try {
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.indexFlaggedTicket(requestBody);
      print('response-----> $response');
      return allFlaggedTickeModelFromJson(jsonEncode(response));
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class RemarkHistoryTicketData {
  static Future<String?> apiCall({required Map<String, String?> requestBody}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getRemarkHistoryTicketData(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class TicketHistoryData {
  static Future<String?> apiCall({required Map<String, dynamic> requestBody}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getTicketHistoryData(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class DownloadTicketDocument {
  static Future<dynamic> apiCall({required Map<String, dynamic> requestBody}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.downloadTicketDocument(requestBody);
      print('response document download -----> $response');
      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> ticketCreationDetails({required Map<String, dynamic> requestBody}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getTicketCreationDetails(requestBody);
      print('response ticket creation details -----> $response');
      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> reportsSummaryApiCall({required ReportsRequestModel requestBody}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.downloadSummaryReports(requestBody.toJson());

      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> reportsAuditApiCall({required ReportsRequestModel requestBody}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.downloadAuditReports(requestBody.toJson());

      //print('download response-----> $response');
      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class LogOut {
  static Future<dynamic> logoutApiCall({required String refreshToken}) async {
    try {} catch (e) {}
  }
}

///CeMTDGraph
class CEMTDUptime {
  static Future<dynamic> apiCall({required String ceUserName}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      // print('DownloadTicketDocument requestBody--------------------------------->$requestBody');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCEMTDUptime(ceUserName);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  ///Get MTD Data For Single User
  static Future<String?> getMtdDataSingleUser({required String username}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      print('--------------------------------->');
      Map<String, dynamic> requestBody = {
        "username": username,
      };
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getMtdDataSingleUser(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('getMtdDataSingleUser Error >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> mtdUpTimeForAtm({required String atmId}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      // print('DownloadTicketDocument requestBody--------------------------------->$requestBody');
      var map = {"atmId": atmId};
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getMTDupTimeForAtm(map);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> raisedTicketCountForAtm({required String atmId}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      // print('DownloadTicketDocument requestBody--------------------------------->$requestBody');
      var map = {"atmId": atmId};
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getRaisedForAtm(map);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class CEDetails {
  static Future<dynamic> apiCall({required String ceUserName}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      // print('DownloadTicketDocument requestBody--------------------------------->$requestBody');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCEDetails(ceUserName);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> downLoadCSVFileApiCall({required String ceUserName}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.downloadCsvFile(ceUserName);
      print("CSVResponse${response}");

      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> machineCount({required String ceUserName}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.machinesCount(ceUserName);
      print("CSVResponse${response}");

      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<dynamic> downLoadExcelFileApiCall({required String ceUserName}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.downloadExcelFile(ceUserName);

      print('download response-----> $response');
      return response;
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class CERaisedTicketCount {
  static Future<dynamic> apiCall({required String ceUserName}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      // print('DownloadTicketDocument requestBody--------------------------------->$requestBody');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCERaisedTicketCount(ceUserName);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class CEsATMDataList {
  static Future<dynamic> apiCall({required String ceUserName}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      // print('DownloadTicketDocument requestBody--------------------------------->$requestBody');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCEsATMDetails(ceUserName);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class CEsATMUptimeStatus {
  static Future<dynamic> apiCall({required Map<String, dynamic> requestBody}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCEUptimeStatus(requestBody);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class CMPortalAtmDetails {
  static Future<String> apiCall({required String cmName}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCMAtmDetails(cmName);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      rethrow;
    }
  }
}

class DownloadCMCsvAtmIndex {
  static Future<dynamic> apiCall({required String cmName}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCsvAtmIndex(cmName);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class DownloadCMExcelAtmIndex {
  static Future<dynamic> apiCall({required String cmName}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getExcelAtmIndex(cmName);
      return response.toString();
    } catch (e) {
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class FlagStatus {
  static Future<int?> updateFlagStatus({required Map<String, dynamic> requestBody}) async {
    try {
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.updateFlagStatus(requestBody);
      print('response-----> $response');
      return int.parse(response.toString());
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class SubmitComment {
  static Future<String?> submitComment({required Map<String, dynamic> requestBody}) async {
    try {
      final client = ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.submitComment(requestBody);
      print('response-----> $response');
      return response.toString();
    } on DioException catch (e) {
      Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class CEsATMSiteDetails {
  static Future<String?> apiCall({required String atmId}) async {
    try {
      // Fluttertoast.showToast(msg: 'userLogin');
      // print('DownloadTicketDocument requestBody--------------------------------->$requestBody');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCeAtmSiteDetails(atmId);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class CesSingleAtmTicketDetails {
  static Future<String?> getSingleAtmTicketDetails({required String atmId, required String ceId}) async {
    try {
      final response = await ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getSingleAtmTicketDetails(atmId, ceId);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      log('getSingleAtmTicketDetails Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  ///photoVideoGalleryAPICall
  static Future<String> getPhotoVideoApiCall({
    required String atmId,
  }) async {
    try {
      Map<String, dynamic> requestBody = {
        "atmid": atmId,
      };
      final response = await ApiClient(
        Dio(
          BaseOptions(
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).photoVideoGallery(requestBody);
      //log('getCeOpenTicketDetailsAllApiCall response-----> $response');
      return response!;
    } catch (e) {
      log('getphotoVideoGalleryApiCall Error $e');
      LogOutOn401().logOutOn401(e.toString());
      rethrow;
    }
  }

  static Future<String?> getEtaTravelDetails({required String atmId, required String ticketNumber}) async {
    try {
      var map = {"atmId": atmId, "ticketNumber": ticketNumber};
      final response = await ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      ).getEtaTravelDetails(map);
      // print('response-----> $response');
      return response.toString();
    } catch (e) {
      log('getSingleAtmTicketDetails Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class GetSubCallTypeAndOwner {
  static Future<String?> getOwnerList({required Map<String, dynamic> requestBody}) async {
    try {
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getOwnerList(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<String?> getSubCallTypeList({required Map<String, dynamic> requestBody}) async {
    try {
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getSubCallTypeList(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }

  static Future<String?> getCustomerList({required Map<String, dynamic> requestBody}) async {
    try {
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.getCustomerList(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class TicketsApi {
  static Future<String?> updateFlagStatus({required Map<String, dynamic> requestBody}) async {
    try {
      print('--------------------------------->');
      final client = ApiClient(
        Dio(
          BaseOptions(
            // baseUrl: service,
            baseUrl: ApiEndpoints.baseUrl,
            contentType: "application/json",
            headers: {},
          ),
        )..interceptors.addAll([AuthInterceptor()]),
      );
      final response = await client.updateTicketFlagStatus(requestBody);
      print('response-----> $response');
      return response.toString();
    } catch (e) {
      // Fluttertoast.showToast(msg: "Something went wrong.\nPlease contact admin");
      print('Error $e');
      LogOutOn401().logOutOn401(e.toString());
      return null;
    }
  }
}

class LogOutOn401 {
  logOutOn401(String response) {
    if (response.contains("401")) {
      serviceLocator<LoginBloc>().add(LogoutClickEvent());

      serviceLocator<AppRouter>().replaceAll([LoginRoute()]);

      // navState!.pushNamedAndRemoveUntil(SignInPage.route, (route) => false);
      return;
    }
  }
}
