import 'dart:convert';
import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/api_endpoints.dart';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/guidelines/data/models/guidelines_response_model.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class GuidelinesDataSource {
  Future<RequestStatus<GuidelinesEntity>> getGuidelinesData({
    required UseCaseRequestModel useCaseRequestModel,
  });

}

class GuidelinesDataSourceImpl extends GuidelinesDataSource {
  HttpClientManager httpClientManager;

  GuidelinesDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<GuidelinesEntity>> getGuidelinesData({
    required UseCaseRequestModel useCaseRequestModel,
    bool isTestCaseRun = false
  }) async {
    try {
      String certificatePath = CommonStrings.uatCertificate;
      if(FlavorConfig.isProduction())
      {
        certificatePath = CommonStrings.prodCertificate;
      }
      var header = await ApiHeader.getHeader(isTestCaseRun: isTestCaseRun);
      APIResponseStatusModel response = await httpClientManager.getAPI(
        apiURL: APIEndPoints().Guidelines_URL,
        header: header,
        onSecurity: true,
        certificatePath: certificatePath
      );
      if (response.status == APIResponseStatusModel.success) {
        // print("response.body! ${response.body!}");
        var res = guidelinesResponseModelFromJson(jsonEncode(response.body));
        GuidelinesEntity data = GuidelinesEntity(body: res.content.replaceAll("\\", "").replaceAll("\r\n", ""));
        return RequestStatus<GuidelinesEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<GuidelinesEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<GuidelinesEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}