
import 'dart:convert';
import 'package:ceworkflow/app/core/api_header.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/data_source/leaderboard_data_source.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/month_year_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/apply_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/load_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/month_year_entity.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/http_client.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Mocks
class MockHttpClientManager extends Mock implements HttpClientManager {}

class MockApiHeader extends Mock implements ApiHeader {} // If ApiHeader has non-static methods you need to mock

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

class MockLeaderboardDataSource extends Mock implements LeaderBoardDataSource {}

class MockHttpClient extends Mock implements HttpClientManager {}


void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockHttpClient mockHttpClient;
  late LeaderBoardDataSourceImpl dataSource;

    setUpAll(() {
      // Fallback for any() from mocktail if complex types are used
      registerFallbackValue(Uri.parse('http://example.com'));
      registerFallbackValue(MockUseCaseRequestModel());
      FlavorConfig(
          flavor: Flavor.DEV,
          color: ColorWrapper.whiteColor,
          appVersion: "v1.0.51",
          values: FlavorValues(
            baseUrl: "https://ops360uat.hitachi-payments.com/ops/gateway",
          ));
    });

    setUp(() {
      mockHttpClient = MockHttpClient();
      dataSource = LeaderBoardDataSourceImpl(httpClientManager: mockHttpClient);
      SharedPreferences.setMockInitialValues({});
    });

  final tUseCaseRequestModel = UseCaseRequestModel();

  ///Month Year Data Source Test Case
  test('Leaderboard Month Year Data Source - should return score if the http call completes successfully', () async {
    // Arrange
    final monthYearResponseJson = [
      {
        "monthyear": "Mar 2025"
      },
      {
        "monthyear": "Feb 2025"
      }
    ];

    var res = monthYearResponseModelFromJson(jsonEncode(monthYearResponseJson));
    MonthYearEntity data = MonthYearEntity(monthYearList: res);

    when(() => mockHttpClient.getAPI(
      apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/leader-board/incentive-month-year",//APIEndPoints().ScorecardURL,
      header: any(named: 'header'),
    )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: monthYearResponseJson);
    });
    // Act
    final result = await dataSource.getMonthYearData(useCaseRequestModel: tUseCaseRequestModel,isTestCaseRun: true);

    // Assert
    expect(result.status, RequestStatus<MonthYearEntity>(
      RequestStatus.SUCCESS,
      null,
      data,
    ).status);

    verify(() => mockHttpClient.getAPI(
      apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/leader-board/incentive-month-year",//APIEndPoints().ScorecardURL,
      header: any(named: 'header'),
    )).called(1);
  });

  const String tErrorMessage = 'Leaderboard Month Year Error';

  test('Leaderboard Month Year Data Source - should return Error failure when the call to data source is unsuccessful', () async {
    // Arrange
    when(() => mockHttpClient.getAPI(
      apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/leader-board/incentive-month-year",
      header: any(named: 'header'),
    )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: tErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.getMonthYearData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(result.status, RequestStatus<MonthYearEntity>(
      RequestStatus.FAILURE,
      tErrorMessage,
      null,
    ).status);

    // verify(() => mockHttpClient.getAPI(
    //   apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/leader-board/incentive-month-year",//APIEndPoints().ScorecardURL,
    //   header: any(named: 'header'),
    // )).called(1);
  });

  // Arrange
  final loadFilterDataResponseJson = {
    "sortingData": [
      {
        "sortId": 1,
        "filterData": "Rank (High - Low)"
      }
    ],
    "zoneDataList": [
      {
        "id": 1,
        "zoneData": "East",
        "userCount": 57
      }
    ],
    "stateDtoList": [
      {
        "id": 25,
        "stateData": "Andhra Pradesh",
        "userCount": 14
      }
    ],
    "cityDataDtoList": [
      {
        "id": 632,
        "cityData": "Adcona Ponda",
        "userCount": 1
      }
    ]
  };


  final loadFilterDataRequestModel = {
    "selectedZone": null,
    "selectedState": null,
    "selectedCity": null,
    "role":"ce"
  };

  final applyFilterDataRequestModel = {
    "selectedZone": null,
    "selectedState": null,
    "selectedCity": null,
    "role":"ce"
  };

  final applyFilterDataResponseJson = {
    "count": 8,
    "records": [
      {
        "allIndiaRank": 13,
        "rankChildren": [
          {
            "srno": 1,
            "fullName": "Jitendra Tiwari",
            "target": 89,
            "achieved": 89,
            "differenceTarget": 0,
            "incentiveAmount": "0",
            "consistencyAmount": "0",
            "reward": "0",
            "location": "Lucknow, Uttarpradesh",
            "reportsTo": "vishnu.kumar",
            "profilePicture": "https://ops360uat.hitachi-payments.com/ops/gateway/feign-client/get-profile-picture-file/jitendra.tiwari"
          }
        ]
      },
    ]
  };


  /// Load Filter Data Data Source Test Case
  test('Leaderboard Load Filter Data Source - should return score if the http call completes successfully', () async {


    var res = loadFilterDataResponseModelFromJson(jsonEncode(loadFilterDataResponseJson));
    LoadFilterDataEntity data = LoadFilterDataEntity(zoneDataList: res.zoneDataList,stateDtoList: res.stateDtoList, cityDataDtoList: res.cityDataDtoList,sortDataList: res.sortDataList);

    when(() => mockHttpClient.postAPI(
      apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/filter/leaderboard-filter-data",
      header: any(named: 'header'),
      body: loadFilterDataRequestModel
    )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: loadFilterDataResponseJson);
    });
    // Act
    final result = await dataSource.loadFilterData(useCaseRequestModel: UseCaseRequestModel(body: loadFilterDataRequestModel),isTestCaseRun: true);

    // Assert
    expect(result.status, RequestStatus<LoadFilterDataEntity>(
      RequestStatus.SUCCESS,
      null,
      data,
    ).status);

    verify(() => mockHttpClient.postAPI(
        apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/filter/leaderboard-filter-data",
        header: any(named: 'header'),
        body: loadFilterDataRequestModel
    )).called(1);
  });

  const String loadFilterDataErrorMessage = 'Leaderboard Month Year Error';

  test('Leaderboard Load Filter Data Source - should return Error failure when the call to data source is unsuccessful', () async {
    // Arrange
    when(() => mockHttpClient.postAPI(
        apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/filter/leaderboard-filter-data",
        header: any(named: 'header'),
        body: loadFilterDataRequestModel
    )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: loadFilterDataErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.loadFilterData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(result.status, RequestStatus<LoadFilterDataEntity>(
      RequestStatus.FAILURE,
      loadFilterDataErrorMessage,
      null,
    ).status);

    // verify(() => mockHttpClient.postAPI(
    //     apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/filter/leaderboard-filter-data",
    //     header: any(named: 'header'),
    //     body: any(named: 'params')
    // )).called(1);
  });

  /// Load Filter Data Data Source Test Case
  test('Leaderboard Load Filter Data Source - should return score if the http call completes successfully', () async {

    var res = applyFilterDataResponseModelFromJson(jsonEncode(applyFilterDataResponseJson));
    ApplyFilterDataEntity data = ApplyFilterDataEntity(count: res.count, records: res.records);

    when(() => mockHttpClient.postAPI(
        apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/leader-board/data",
        header: any(named: 'header'),
        body: applyFilterDataRequestModel
    )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: applyFilterDataResponseJson);
    });
    // Act
    final result = await dataSource.applyFilterData(useCaseRequestModel: UseCaseRequestModel(body: applyFilterDataRequestModel),isTestCaseRun: true);

    // Assert
    expect(result.status, RequestStatus<ApplyFilterDataEntity>(
      RequestStatus.SUCCESS,
      null,
      data,
    ).status);

    verify(() => mockHttpClient.postAPI(
        apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/leader-board/data",
        header: any(named: 'header'),
        body: applyFilterDataRequestModel
    )).called(1);
  });

  const String applyFilterDataErrorMessage = 'Leaderboard Apply Filter Error';

  test('Leaderboard Apply Filter Data Source - should return Error failure when the call to data source is unsuccessful', () async {
    // Arrange
    when(() => mockHttpClient.postAPI(
        apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/leader-board/data",
        header: any(named: 'header'),
        body: applyFilterDataRequestModel
    )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: applyFilterDataErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.applyFilterData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(result.status, RequestStatus<ApplyFilterDataEntity>(
      RequestStatus.FAILURE,
      applyFilterDataErrorMessage,
      null,
    ).status);

    // verify(() => mockHttpClient.postAPI(
    //     apiURL: "https://ops360uat.hitachi-payments.com/ops/gateway/app/leader-board/data",
    //     header: any(named: 'header'),
    //     body: any(named: 'params')
    // )).called(1);
  });
}