import 'dart:convert';
import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/api_endpoints.dart';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/language_screen/data/models/language_response_model.dart';
import 'package:ceworkflow/app/feature/language_screen/domain/entities/language_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class LanguageDataSource {
  Future<RequestStatus<LanguageEntity>> loadLanguage({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class LanguageDataSourceImpl extends LanguageDataSource {
  HttpClientManager httpClientManager;

  LanguageDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<LanguageEntity>> loadLanguage({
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
        apiURL: APIEndPoints().LanguageURL,
        header: header,
        onSecurity: true,
        certificatePath: certificatePath
      );
      print("Language DS - ${response.body}");
      if (response.status == APIResponseStatusModel.success) {
        var res = languageResponseModelFromJson(jsonEncode(response.body));
        LanguageEntity data = LanguageEntity(languageList: res);
        return RequestStatus<LanguageEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<LanguageEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<LanguageEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

}