import 'dart:convert';
import 'package:ceworkflow/app/core/api_endpoints.dart';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/feature/scorecard/data/data_source/scorecard_data_source.dart';
import 'package:ceworkflow/app/feature/scorecard/data/models/scorecard_response_model.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

// Mocks
class MockHttpClientManager extends Mock implements HttpClientManager {}

class MockApiHeader extends Mock
    implements
        ApiHeader {} // If ApiHeader has non-static methods you need to mock

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

// Mock for UseCaseRequestModel if needed for body comparison, etc.
class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

class MockMyScorecardDataSource extends Mock implements ScoreCardDataSource {}

class MockHttpClient extends Mock implements HttpClientManager {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockHttpClient mockHttpClient;
  late ScoreCardDataSourceImpl dataSource;
  late MockFlutterSecureStorage mockSecureStorage;

  setUpAll(() {
    // Fallback for any() from mocktail if complex types are used
    registerFallbackValue(Uri.parse('http://example.com'));
    registerFallbackValue(MockUseCaseRequestModel());
    FlavorConfig(
        flavor: Flavor.DEV,
        color: ColorWrapper.whiteColor,
        appVersion: "v1.0.51",
        values: FlavorValues(
          baseUrl: "https://ops360dev.hitachi-payments.com/ops/gateway",
        ));
  });

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = ScoreCardDataSourceImpl(httpClientManager: mockHttpClient);
    mockSecureStorage = MockFlutterSecureStorage();
    SharedPreferences.setMockInitialValues({});
  });

  final tUseCaseRequestModel = UseCaseRequestModel();

  test(
      'Scorecard Data Source - should return score if the http call completes successfully',
      () async {
    // Arrange
    final tUserIncentiveListJson = [
      {
        "title": "Financial Year: 2024-2025",
        "financialYearData": [
          {
            "id": 1,
            "monthName": "February",
            "year": 2025,
            "target": 106,
            "achieved": 103,
            "rank": 16,
            "incentiveAmount": 0.0,
            "totalIncentiveAmount": 0.0,
            "consistencyBonusAmount": 0.0
          },
          {
            "id": 2,
            "monthName": "March",
            "year": 2025,
            "target": 107,
            "achieved": 98,
            "rank": 4,
            "incentiveAmount": 0.0,
            "totalIncentiveAmount": 0.0,
            "consistencyBonusAmount": 0.0
          }
        ]
      }
    ];

    var res =
        scoreCardResponseModelFromJson(jsonEncode(tUserIncentiveListJson));
    ScoreCardEntity data = ScoreCardEntity(scorecardList: res);

    when(() => mockHttpClient.getAPI(
          apiURL:
              "https://ops360uat.hitachi-payments.com/ops/gateway/app/score-card/data", //APIEndPoints().ScorecardURL,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(
          status: RequestStatus.SUCCESS,
          message: null,
          body: tUserIncentiveListJson);
    });
    // Act
    final result = await dataSource.getScoreCardData(
        useCaseRequestModel: tUseCaseRequestModel, isTestCaseRun: true);

    // Assert
    expect(
        result.status,
        RequestStatus<ScoreCardEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        ).status);
  });

  const String tErrorMessage = 'ScoreCard Error';

  test(
      'Scorecard Data Source - should return Error failure when the call to data source is unsuccessful',
      () async {
    // Arrange
    when(() => mockHttpClient.getAPI(
          apiURL:
              "https://ops360uat.hitachi-payments.com/ops/gateway/app/score-card/data", //APIEndPoints().ScorecardURL,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(
          status: RequestStatus.FAILURE, message: tErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.getScoreCardData(
        useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<ScoreCardEntity>(
          RequestStatus.FAILURE,
          tErrorMessage,
          null,
        ).status);
  });
}
