import 'dart:convert';

import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/params/api_header.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/feature/leader_board/data/data_sources/leader_board_datasource.dart';
import 'package:ops360/app/feature/leader_board/data/models/download_file_request.dart';
import 'package:ops360/app/feature/leader_board/data/models/download_file_response.dart';
import 'package:ops360/app/feature/leader_board/data/models/filter_data_request.dart';
import 'package:ops360/app/feature/leader_board/data/models/filter_data_response.dart';
import 'package:ops360/app/feature/leader_board/data/models/leader_board_request.dart';
import 'package:ops360/app/feature/leader_board/data/models/leader_board_response.dart';
import 'package:ops360/app/feature/leader_board/data/models/month_model.dart';
import 'package:ops360/app/feature/leader_board/data/models/search_data_request_model.dart';
import 'package:ops360/app/feature/leader_board/data/models/search_items_response.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/filter_data_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/leader_board_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/month_list_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/search_item_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

// Mocks
class MockHttpClientManager extends Mock implements WebHttpClientManager {}

class MockApiHeader extends Mock implements ApiHeader {} // If ApiHeader has non-static methods you need to mock

// Mock for UseCaseRequestModel if needed for body comparison, etc.
class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

class MockMyScorecardDataSource extends Mock implements LeaderBoardDatasource {}

class MockHttpClient extends Mock implements WebHttpClientManager {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockHttpClient mockHttpClient;
  late LeaderBoardDatasourceImpl dataSource;

  setUpAll(() {
    registerFallbackValue(Uri.parse('http://example.com'));
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = LeaderBoardDatasourceImpl(webHttpClientManager: mockHttpClient);
    SharedPreferences.setMockInitialValues({});
  });

  final tUseCaseRequestModel = UseCaseRequestModel();

  /// MonthYear list api testCase
  test('should return MonthList response if the http call completes successfully', () async {
    // Arrange
    final tMonthYearListJson = [
      {"srno": 1, "displayMonth": "January"},
      {"srno": 2, "displayMonth": "February"},
      // ... other months
    ];

    var res = monthModelFromJson(jsonEncode(tMonthYearListJson));
    MonthListEntity data = MonthListEntity(monthModelList: res);

    when(() => mockHttpClient.getAPI(
          apiURL: ApiEndpoints.monthListUrl,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: tMonthYearListJson);
    });

    // Act
    final result = await dataSource.getMonthList();

    // Assert
    expect(
        result.status,
        RequestStatus<MonthListEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        ).status);

    // Verify
    verify(() => mockHttpClient.getAPI(
          apiURL: ApiEndpoints.monthListUrl,
          header: any(named: 'header'),
        )).called(1);
  });

  const String tErrorMessage = 'ScoreCard Error';

  test('should return Error failure when the call to data source is unsuccessful', () async {
    // Arrange
    when(() => mockHttpClient.getAPI(
          apiURL: ApiEndpoints.monthListUrl,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: tErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.getMonthList();

    // Assert
    expect(
        result.status,
        RequestStatus<MonthListEntity>(
          RequestStatus.FAILURE,
          tErrorMessage,
          null,
        ).status);

    // Verify
    verify(() => mockHttpClient.getAPI(
          apiURL: ApiEndpoints.monthListUrl,
          header: any(named: 'header'),
        )).called(1);
  });

  /// LeaderBoard api testCase
  test('should return LeaderBoardData response if the http call completes successfully', () async {
    // Arrange
    final tLeaderBoardDataJson = {
      "totalcounts": 2,
      "filterdata": [
        {
          "allIndiaRank": 1,
          "children": [
            {
              "srno": 1,
              "fullName": "John Doe",
              // ... other fields
            }
          ]
        },
        // ... other ranks
      ]
    };

    LeaderBoardRequest tLeaderBoardRequestJson = LeaderBoardRequest(
      monthYear: "2023-10",
      userType: "Sales",
      // ... other fields
    );

    tUseCaseRequestModel.body = leaderBoardRequestToJson(tLeaderBoardRequestJson);

    var res = leaderBoardResponseFromJson(jsonEncode(tLeaderBoardDataJson));
    LeaderBoardEntity data = LeaderBoardEntity(totalCount: res.totalcounts ?? 0, leaderBoardDataList: res.filterdata);

    when(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardDataUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: tLeaderBoardDataJson);
    });

    // Act
    final result = await dataSource.getLeaderBoardData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<LeaderBoardEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        ).status);

    // Verify
    verify(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardDataUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).called(1);
  });

  const String tLeaderBoardErrorMessage = 'LeaderBoard Data Error';

  test('should return Error failure when the call to data source is unsuccessful', () async {
    LeaderBoardRequest tLeaderBoardRequestJson = LeaderBoardRequest(
      monthYear: "2023-10",
      userType: "Sales",
      // ... other fields
    );

    tUseCaseRequestModel.body = leaderBoardRequestToJson(tLeaderBoardRequestJson);

    // Arrange
    when(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardDataUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: tLeaderBoardErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.getLeaderBoardData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<LeaderBoardEntity>(
          RequestStatus.FAILURE,
          tLeaderBoardErrorMessage,
          null,
        ).status);

    // Verify
    verify(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardDataUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).called(1);
  });

  /// SearchItem api TestCase
  test('should return SearchItem response if the http call completes successfully', () async {
    // Arrange
    final tSearchItemDataJson = [
      {"fullName": "John Doe"},
      {"fullName": "Jane Smith"},
      // ... other names
    ];

    SearchItemsRequest tSearchItemRequestJson = SearchItemsRequest(
      monthYear: "2023-10",
      userType: "Sales",
    );

    tUseCaseRequestModel.body = searchItemsRequestToJson(tSearchItemRequestJson);

    var res = searchItemsResponseFromJson(jsonEncode(tSearchItemDataJson));
    SearchItemEntity data = SearchItemEntity(searchItemDataList: res);

    when(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.searchUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: tSearchItemDataJson);
    });

    // Act
    final result = await dataSource.getSearchItemData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<SearchItemEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        ).status);

    // Verify
    verify(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.searchUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).called(1);
  });

  const String tSearchItemErrorMessage = 'SearchItem Data Error';

  test('should return Error failure when the call to data source is unsuccessful', () async {
    SearchItemsRequest tSearchItemRequestJson = SearchItemsRequest(
      monthYear: "2023-10",
      userType: "Sales",
    );

    tUseCaseRequestModel.body = searchItemsRequestToJson(tSearchItemRequestJson);

    // Arrange
    when(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.searchUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: tSearchItemErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.getSearchItemData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<SearchItemEntity>(
          RequestStatus.FAILURE,
          tSearchItemErrorMessage,
          null,
        ).status);

    // Verify
    verify(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.searchUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).called(1);
  });

  /// Filter Data api test
  test('should return FilterData response if the http call completes successfully', () async {
    // Arrange
    final tFilterDataJson = {
      "sortingData": [
        {"sortId": 1, "filterData": "Highest Achieved"},
        {"sortId": 2, "filterData": "Lowest Achieved"},
      ],
      "minMaxValues": {
        "minAchieved": 50,
        "maxAchieved": 150,
      },
      "zoneList": [
        {"id": "1", "name": "North Zone"},
        {"id": "2", "name": "South Zone"},
      ],
      "stateList": [
        {"id": "1", "name": "California"},
        {"id": "2", "name": "Texas"},
      ],
      "cityList": [
        {"id": "1", "name": "Los Angeles"},
        {"id": "2", "name": "Houston"},
      ],
    };

    FilterDataRequest tFilterDataRequestJson = FilterDataRequest(
      zoneList: "South",
      stateList: "Bihar",
      cityList: "Mumbai",
    );

    tUseCaseRequestModel.body = filterDataRequestToJson(tFilterDataRequestJson);

    var res = filterDataResponseFromJson(jsonEncode(tFilterDataJson));
    FilterDataEntity data = FilterDataEntity(
      zoneList: res.zoneList,
      stateList: res.stateList,
      cityList: res.cityList,
      sortFilterList: res.sortFilterList,
      targetRange: res.targetRange,
    );

    when(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardFilterDataUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: tFilterDataJson);
    });

    // Act
    final result = await dataSource.getFilterData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<FilterDataEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        ).status);

    // Verify
    verify(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardFilterDataUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).called(1);
  });

  const String tFilterDataErrorMessage = 'Filter Data Error';

  test('should return Error failure when the call to data source is unsuccessful', () async {
    FilterDataRequest tFilterDataRequestJson = FilterDataRequest(
      zoneList: "South",
      stateList: "Bihar",
      cityList: "Mumbai",
    );

    tUseCaseRequestModel.body = filterDataRequestToJson(tFilterDataRequestJson);

    // Arrange
    when(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardFilterDataUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: tFilterDataErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.getFilterData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<FilterDataEntity>(
          RequestStatus.FAILURE,
          tFilterDataErrorMessage,
          null,
        ).status);

    // Verify
    verify(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardFilterDataUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).called(1);
  });

  /// DownloadFile api test
  test('should return Download Data response if the http call completes successfully', () async {
    // Arrange
    final tDownloadDataJson = {"message": "Document downloaded successfully."};

    DownloadDocumentRequest tDownloadDocumentRequestJson = DownloadDocumentRequest(
      monthYear: "Jan 25",
      userType: "CE",
    );

    tUseCaseRequestModel.body = downloadDocumentRequestToJson(tDownloadDocumentRequestJson);

    var res = downloadDocumentResponseFromJson(jsonEncode(tDownloadDataJson));
    DownloadFileEntity data = DownloadFileEntity(downloadData: res.message ?? "");

    when(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardDownFileUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.SUCCESS, message: null, body: tDownloadDataJson);
    });

    // Act
    final result = await dataSource.getExcelData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<DownloadFileEntity>(
          RequestStatus.SUCCESS,
          null,
          data,
        ).status);

    // Verify
    verify(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardDownFileUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).called(1);
  });

  const String tDownLoadFileErrorMessage = 'DownloadFileError Error';

  test('should return Error failure when the call to data source is unsuccessful', () async {
    DownloadDocumentRequest tDownloadDocumentRequestJson = DownloadDocumentRequest(
      monthYear: "Jan 25",
      userType: "CE",
    );

    tUseCaseRequestModel.body = downloadDocumentRequestToJson(tDownloadDocumentRequestJson);

    // Arrange
    when(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardDownFileUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).thenAnswer((_) async {
      return APIResponseStatusModel(status: RequestStatus.FAILURE, message: tDownLoadFileErrorMessage, body: null);
    });

    // Act
    final result = await dataSource.getExcelData(useCaseRequestModel: tUseCaseRequestModel);

    // Assert
    expect(
        result.status,
        RequestStatus<DownloadFileEntity>(
          RequestStatus.FAILURE,
          tDownLoadFileErrorMessage,
          null,
        ).status);

    // Verify
    verify(() => mockHttpClient.postAPI(
          apiURL: ApiEndpoints.leaderBoardDownFileUrl,
          body: tUseCaseRequestModel.body,
          header: any(named: 'header'),
        )).called(1);
  });
}
