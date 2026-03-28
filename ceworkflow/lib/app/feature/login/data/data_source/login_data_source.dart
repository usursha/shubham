import 'dart:convert';
import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/api_endpoints.dart';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/login/data/models/login_response_model.dart';
import 'package:ceworkflow/app/feature/login/data/models/user_details_response_model.dart';
import 'package:ceworkflow/app/feature/login/domain/entities/login_entity.dart';
import 'package:ceworkflow/app/feature/login/domain/entities/user_details_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class LoginDataSource {
  Future<RequestStatus<LoginEntity>> loginUser({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<UserDetailsEntity>> userDetails({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class LoginDataSourceImpl extends LoginDataSource {
  HttpClientManager httpClientManager;

  LoginDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<LoginEntity>> loginUser({
    required UseCaseRequestModel useCaseRequestModel,
    bool isTestCaseRun = false
  }) async {
    try {
      String certificatePath = CommonStrings.uatCertificate;
      if(FlavorConfig.isProduction())
      {
        certificatePath = CommonStrings.prodCertificate;
      }
      var header = await ApiHeader.getLoginHeader();
      APIResponseStatusModel response = await httpClientManager.postAPI(
        apiURL: APIEndPoints().LoginURL,
        header: header,
        body: useCaseRequestModel.body,
        onSecurity: true,
        certificatePath: certificatePath
      );
      print("loginUser DS - ${response.body}");
      if (response.status == APIResponseStatusModel.success) {
        var res = loginResponseModelFromJson(jsonEncode(response.body));
        LoginEntity data = LoginEntity(loginResponseModel: res);
        return RequestStatus<LoginEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<LoginEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<LoginEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<UserDetailsEntity>> userDetails({
    required UseCaseRequestModel useCaseRequestModel,
    bool isTestCaseRun = false
  }) async {
    try {

      String certificatePath = CommonStrings.uatCertificate;
      if(FlavorConfig.isProduction())
      {
        certificatePath = CommonStrings.prodCertificate;
      }
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await httpClientManager.getAPI(
        apiURL: APIEndPoints().UserDetailsURL,
        header: header,
        onSecurity: true,
        certificatePath: certificatePath
      );
      print("userDetails response ${response.status} - ${response.body} - ${response.message}");
      if (response.status == APIResponseStatusModel.success) {
        var res = userDetailsResponseModelFromJson(jsonEncode(response.body));
        UserDetailsEntity data = UserDetailsEntity(userDetailsResponseModel: res);
        return RequestStatus<UserDetailsEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<UserDetailsEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<UserDetailsEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}