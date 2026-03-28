import 'dart:convert';
import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/api_endpoints.dart';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/scorecard/data/models/scorecard_response_model.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

abstract class ScoreCardDataSource {
  Future<RequestStatus<ScoreCardEntity>> getScoreCardData({
    required UseCaseRequestModel useCaseRequestModel,
  });

}

class ScoreCardDataSourceImpl extends ScoreCardDataSource {
  HttpClientManager httpClientManager;

  ScoreCardDataSourceImpl({required this.httpClientManager});

  @override
  Future<RequestStatus<ScoreCardEntity>> getScoreCardData({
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
        apiURL: APIEndPoints().ScorecardURL,
        header: header,
        onSecurity: true,
        certificatePath: certificatePath
      );
      if (response.status == APIResponseStatusModel.success) {
        // String dummy_response = await rootBundle.loadString('assets/dummy_json/scorecard_response.json');
        // var res = scoreCardResponseModelFromJson(dummy_response);
        var res = scoreCardResponseModelFromJson(jsonEncode(response.body));
        ScoreCardEntity data = ScoreCardEntity(scorecardList: res);
        return RequestStatus<ScoreCardEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        );
      } else {
        return RequestStatus<ScoreCardEntity>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<ScoreCardEntity>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}