import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/params/api_header.dart';
import 'package:monitoring/api/api_endpoints.dart';
import 'package:monitoring/api/api_response.dart';
import 'package:monitoring/api/http_client.dart';
import 'package:monitoring/features/login/data/model/logout_model.dart';
import 'package:monitoring/features/login/data/model/sign_response_model.dart';
import '../../domain/entity/login_entity.dart';

abstract class LoginDataSource {
  Future<RequestStatus<BulkUploadEntity>> onLogin({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<LogoutModel>> onLogout({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class LoginDataSourceImpl extends LoginDataSource {
  HttpClientManager httpClientManager;

  LoginDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<BulkUploadEntity>> onLogin({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getLoginHeader();

      APIResponseStatusModel response = await httpClientManager.postAPI(
        apiURL: ApiEndpoints.loginURL,
        header: header,
        body: useCaseRequestModel.body,
      );

      if (kDebugMode) {
        print("getLogin response ${response.body}");
        print("getLogin response type ${response.body.runtimeType}");
      }

      print("getLogin response.status! ${response.status}");

      if (response.status == APIResponseStatusModel.success) {
        SignInResponseModel signInResponseModel =
            SignInResponseModel.fromJson(json.decode(response.body)['data']);
        print(signInResponseModel);
        return RequestStatus<BulkUploadEntity>(
          RequestStatus.SUCCESS,
          null,
          signInResponseModel.toEntity(),
        );
      } else if (response.status == APIResponseStatusModel.unauthorized) {
        return RequestStatus<BulkUploadEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      } else {
        return RequestStatus<BulkUploadEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
        print('getLogin  catch - ${e.toString()}');
      }
      return RequestStatus<BulkUploadEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<LogoutModel>> onLogout(
      {required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getLoginHeader();

      APIResponseStatusModel response = await httpClientManager.postAPI(
        apiURL: ApiEndpoints.logoutURL,
        header: header,
        body: useCaseRequestModel.body,
      );

      if (kDebugMode) {
        print("onLogout response ${response.body}");
        print("onLogout response type ${response.body.runtimeType}");
      }

      print("onLogout response.status! ${response.status}");

      return await ApiResponse<LogoutModel>(
        response: response,
        methodName: "onLogout",
        decode: (res) => LogoutModel.fromJson(jsonDecode(res)),
      ).get();
    } catch (e, st) {
      if (kDebugMode) {
        print(st);
        print('onLogout catch - ${e.toString()}');
      }
      return RequestStatus<LogoutModel>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
