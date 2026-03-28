import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/api_response_sucess_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/feature/login/data/model/sign_response_model.dart';
import 'package:ops360/app/feature/login/domain/entity/login_entity.dart';

import '../../../../core/common/api_header.dart';
import '../model/sign_in_request_model.dart';

abstract class LoginDataSource {
  Future<RequestStatus<BulkUploadEntity>> getLogin({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class LoginDataSourceImpl extends LoginDataSource {
  WebHttpClientManager webHttpClientManager;

  LoginDataSourceImpl({required this.webHttpClientManager});

  @override
  Future<RequestStatus<BulkUploadEntity>> getLogin({
    required UseCaseRequestModel useCaseRequestModel,
  }) async {
    try {
      var header = await ApiHeader.getLoginHeader();

      APIResponseStatusModel response = await webHttpClientManager.postAPI(
        apiURL: ApiEndpoints.loginURL,
        header: header,
        body: useCaseRequestModel.body,
      );

      if (kDebugMode) {
        print("My Tasks Data Source ${response.body}");
      }

      //var data = apiResponseSuccessModelFromJson(response.body!);

      print("response.body! ${response.status}");

      // if(response.body == null){
      //   return RequestStatus<BulkUploadEntity>(
      //     RequestStatus.FAILURE,
      //     response.message,
      //     null,
      //   );
      // }
      if (response.status == APIResponseStatusModel.success) {
        SignInResponseModel signInResponseModel = signInResponseModelFromJson(json.encode(response.body));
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
        print('Products Data Source  catch${e.toString()}');
      }
      return RequestStatus<BulkUploadEntity>(
        RequestStatus.FAILURE,
        "Something Went Wrong",
        null,
      );
    }
  }
}
