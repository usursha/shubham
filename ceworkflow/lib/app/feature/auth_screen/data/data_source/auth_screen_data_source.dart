import 'dart:convert';
import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/api_endpoints.dart';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/auth_screen/data/models/app_config_response_model.dart';
import 'package:ceworkflow/app/feature/auth_screen/domain/entities/app_config_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class AuthScreenDataSource {
  Future<RequestStatus<AppConfigEntity>> getAppConfigData({
    required UseCaseRequestModel useCaseRequestModel,
  });

}

class AuthScreenDataSourceImpl extends AuthScreenDataSource {
  HttpClientManager httpClientManager;

  AuthScreenDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<AppConfigEntity>> getAppConfigData({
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
      APIResponseStatusModel response = await httpClientManager.getAPI(
        apiURL: APIEndPoints().AppConfigURL,
        header: header,
        onSecurity: true,
        certificatePath: certificatePath
      );
      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
        var res = appConfigScreenResponseModelFromJson(jsonEncode(response.body));
        AppConfigEntity data = AppConfigEntity(appConfigScreenResponseModel: res);
        return RequestStatus<AppConfigEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<AppConfigEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<AppConfigEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}