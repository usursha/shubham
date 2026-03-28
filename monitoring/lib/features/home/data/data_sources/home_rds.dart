import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:monitoring/api/api_endpoints.dart';
import 'package:monitoring/api/api_response.dart';
import 'package:monitoring/api/http_client.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/home/data/models/api_response_model.dart';
import 'package:monitoring/features/home/data/models/controller_model.dart';
import 'package:monitoring/features/home/data/models/db_sync_model.dart';
import 'package:monitoring/features/home/data/models/loginDetails.dart';
import 'package:monitoring/features/home/data/models/login_history_model.dart';

abstract class HomeDataSource {
  Future<RequestStatus<DbSyncModel>> getDbSyncDetails();
  Future<RequestStatus<List<ControllerModel>>> getAllApiList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<List<ControllerModel>>> getControllerList({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<List<ApiModel>>> getControllerDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<LoginDetails>> getLoginDetails();
  Future<RequestStatus<List<LoginHistory>>> getLoginHistory({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class HomeDataSourceImpl extends HomeDataSource {
  HttpClientManager httpClientManager;

  HomeDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<DbSyncModel>> getDbSyncDetails() async {
    try {
      var header = await httpClientManager.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.openTicketProcess}");

      APIResponseStatusModel response = await httpClientManager.getAPI(
        apiURL: ApiEndpoints.openTicketProcess,
        header: header,
      );
      print("getDbSyncDetails response --- $response");

      return await ApiResponse<DbSyncModel>(
        response: response,
        methodName: "getDbSyncDetails",
        decode: (res) => DbSyncModel.fromJson(jsonDecode(res)),
      ).get();
    } catch (e) {
      if (kDebugMode) {
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<DbSyncModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<ControllerModel>>> getAllApiList({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await httpClientManager.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.allController}");
      print("api body --- ${useCaseRequestModel.body}");

      APIResponseStatusModel response = await httpClientManager.postAPI(
          apiURL: ApiEndpoints.allController,
          header: header,
          body: useCaseRequestModel.body);

      print("getAllApiList response --- $response");

      return await ApiResponse<List<ControllerModel>>(
          response: response,
          methodName: "getAllApiList",
          decode: (res) {
            return ControllerModel.fromList(jsonDecode(res));
          }).get();
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
        print('getAllApiList catch${e.toString()}');
      }
      return RequestStatus<List<ControllerModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<ControllerModel>>> getControllerList({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await httpClientManager.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.openTicketProcess}");

      APIResponseStatusModel response = await httpClientManager.postAPI(
        apiURL: ApiEndpoints.controllerList,
        header: header,
        body: useCaseRequestModel.body,
      );
      print("getControllerList response --- $response");

      return await ApiResponse<List<ControllerModel>>(
        response: response,
        methodName: "getControllerList",
        decode: (res) => ControllerModel.fromList(jsonDecode(res)),
      ).get();
    } catch (e) {
      if (kDebugMode) {
        print('getControllerList catch${e.toString()}');
      }
      return RequestStatus<List<ControllerModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<ApiModel>>> getControllerDetails({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await httpClientManager.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.controllerDetails}");

      APIResponseStatusModel response = await httpClientManager.postAPI(
        apiURL: ApiEndpoints.controllerDetails,
        header: header,
        body: useCaseRequestModel.body,
      );
      print("getControllerDetails response --- $response");

      return await ApiResponse<List<ApiModel>>(
        response: response,
        methodName: "getControllerDetails",
        decode: (res) => ApiModel.fromList(jsonDecode(res)),
      ).get();
    } catch (e) {
      if (kDebugMode) {
        print('getControllerDetails catch${e.toString()}');
      }
      return RequestStatus<List<ApiModel>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<LoginDetails>> getLoginDetails() async {
    try {
      var header = await httpClientManager.getHeader();

      print("header--- $header");
      print("api--- ${ApiEndpoints.loginDetails}");

      APIResponseStatusModel response = await httpClientManager.getAPI(
        apiURL: ApiEndpoints.userLoginDetails,
        header: header,
      );

      print("getLoginDetails response --- $response");

      return await ApiResponse<LoginDetails>(
          response: response,
          methodName: "getLoginDetails",
          decode: (res) {
            return LoginDetails.fromJson(jsonDecode(res));
          }).get();
    } catch (e) {
      if (kDebugMode) {
        print('getLoginDetails catch${e.toString()}');
      }

      return RequestStatus<LoginDetails>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<LoginHistory>>> getLoginHistory({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await httpClientManager.getHeader();

      print("get 7 days LoginHistory header--- $header");
      print("get 7 days LoginHistory api--- ${ApiEndpoints.loginDetails}");

      // APIResponseStatusModel response = await httpClientManager.getAPI(
      //   apiURL: ApiEndpoints.userLoginDetails,
      //   header: header,
      //   query: useCaseRequestModel.body
      // );

      // var response = [
      //   {
      //     "designation": "App",
      //     "history": [
      //       {
      //         "date": "12-3-25",
      //         "count": 10,
      //         "users": [
      //           {"id": "skldjf", "name": "some name"},
      //           {"id": "skldjf", "name": "some name"},
      //           {"id": "skldjf", "name": "some name"},
      //           {"id": "skldjf", "name": "some name"},
      //           {"id": "skldjf", "name": "some name"}
      //         ]
      //       },
      //       {"date": "11-3-25", "count": 15},
      //       {"date": "10-3-25", "count": 35},
      //       {"date": "9-3-25", "count": 40},
      //       {"date": "8-3-25", "count": 12},
      //       {"date": "7-3-25", "count": 33},
      //       {"date": "6-3-25", "count": 45}
      //     ]
      //   },
      //   {
      //     "designation": "Portal",
      //     "history": [
      //       {"date": "12-3-25", "count": 5},
      //       {"date": "11-3-25", "count": 25},
      //       {"date": "10-3-25", "count": 5},
      //       {"date": "9-3-25", "count": 30},
      //       {"date": "8-3-25", "count": 22},
      //       {"date": "7-3-25", "count": 45},
      //       {"date": "6-3-25", "count": 18}
      //     ]
      //   }
      // ];

      final dataStr = await rootBundle.loadString(
        'assets/data/login_history.json',
      );

      print("get 7 days LoginHistory json decoded --- ${jsonDecode(dataStr)}");

      // var dartObject = response.map((x) => LoginHistory.fromJson(x)).toList();
      var dartObject = LoginHistory.fromList(jsonDecode(dataStr));

      print("get 7 days LoginHistory response --- $dartObject");

      return RequestStatus<List<LoginHistory>>(
        RequestStatus.SUCCESS,
        null,
        dartObject,
      );

      // return await ApiResponse<List<LoginHistory>>(
      //     response: response,
      //     methodName: "get 7 days LoginHistory",
      //     decode: (res) {
      //       return LoginHistory.fromList(jsonDecode(res));
      //     }).get();
    } catch (e, st) {
      if (kDebugMode) {
        print('get 7 days LoginHistory stack trace ${st}');
        print('get 7 days LoginHistory catch${e.toString()}');
      }

      return RequestStatus<List<LoginHistory>>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
