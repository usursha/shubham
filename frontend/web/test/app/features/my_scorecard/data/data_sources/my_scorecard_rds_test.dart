import 'dart:convert'; // Still needed for preparing expected JSON Map/List from strings if necessary
import 'dart:developer' as dev; // For `log` if you keep it in source

import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Framework and Core App Imports
// This is the model that your MyScorecardDataSourceImpl methods return
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
// This is the model that your WebHttpClientManager.getAPI/postAPI returns
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

// Feature Specific Imports
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/feature/my_scorecard/data/data_sources/my_scorecard_rds.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';

// Mocks
class MockHttpClientManager extends Mock implements WebHttpClientManager {}

// Mock for UseCaseRequestModel if needed for body comparison, etc.
class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

// Helper to simulate ApiHeader.getHeader if it's complex or async
// For simplicity, we assume it returns a fixed map.
// In a real app, ApiHeader should be injectable for easier testing.
Future<Map<String, String>> mockApiHeaderGetHeader() async {
  return {'Authorization': 'Bearer test_token'};
}

void main() {
  late MyScorecardDataSourceImpl dataSource;
  late MockHttpClientManager mockHttpClientManager;

  setUpAll(() {
    registerFallbackValue(Uri.parse('http://example.com'));
    registerFallbackValue(MockUseCaseRequestModel());
    // Fallback for the APIResponseStatusModel if used with argThat and generics
    registerFallbackValue(APIResponseStatusModel<dynamic>(status: 0, message: '', body: null));

    // If ApiHeader.getHeader is static and you cannot easily inject it,
    // this is a common workaround for testing, though not ideal.
    // Consider refactoring ApiHeader for testability.
    // For this example, we'll assume direct calls to ApiHeader.getHeader()
    // can be managed or will work in the test environment if simple enough.
    // For robust tests, ApiHeader should be injectable.
  });

  setUp(() {
    mockHttpClientManager = MockHttpClientManager();
    dataSource = MyScorecardDataSourceImpl(webHttpClientManager: mockHttpClientManager);
  });

  final Map<String, String> tDummyHeaders = {'Authorization': 'Bearer test_token'};

  // --- getTotalTeamMembers Tests ---
  group('getTotalTeamMembers', () {
    // This is the expected structure of the JSON body, ALREADY PARSED
    final tTotalTeamMembersJson = {"teamCount": "10", "totalCount": "100"};
    // This is the Dart model instance that fromJson will produce
    final tTotalTeamMembersModel = TotalTeamMembers.fromJson(tTotalTeamMembersJson);

    test('should return RequestStatus.SUCCESS with TotalTeamMembers when the call is successful', () async {
      // Arrange
      // This is the APIResponseStatusModel that WebHttpClientManager.getAPI is expected to return
      final mockApiResponse = APIResponseStatusModel<TotalTeamMembers>(
        status: APIResponseStatusModel.success, // Use the int constant
        message: 'Successfully fetched team members',
        body: tTotalTeamMembersJson, // The PARSED JSON body
      );

      // Mock ApiHeader.getHeader if it's complex or makes external calls
      // For simplicity, assuming it returns tDummyHeaders or can be bypassed if static and simple
      // If ApiHeader.getHeader is static and complex, it makes isolated testing harder.
      // For now, we assume the header logic is separate or simple.

      when(() => mockHttpClientManager.getAPI(
            apiURL: ApiEndpoints.totalTeamMember,
            header: any(named: 'header'), // Assuming ApiHeader.getHeader() is called internally
          )).thenAnswer((_) async => mockApiResponse);

      // Act
      final result = await dataSource.getTotalTeamMembers();

      // Assert
      // The dataSource method returns a RequestStatus (from the framework)
      verify(() => mockHttpClientManager.getAPI(
            apiURL: ApiEndpoints.totalTeamMember,
            header: tDummyHeaders, // Verifying with the expected header
          )).called(1);
      expect(result.status, RequestStatus.SUCCESS); // Framework's RequestStatus enum/const
      expect(result.body, isA<TotalTeamMembers>());
      expect(result.body?.teamCount, tTotalTeamMembersModel.teamCount);
      expect(result.body?.totalCount, tTotalTeamMembersModel.totalCount);
      verify(() => mockHttpClientManager.getAPI(
            apiURL: ApiEndpoints.totalTeamMember,
            header: tDummyHeaders, // Verifying with the expected header
          )).called(1);
    });

    test('should return RequestStatus.FAILURE when the API call returns failure status', () async {
      // Arrange
      final mockApiResponse = APIResponseStatusModel<TotalTeamMembers>(
        status: APIResponseStatusModel.failure, // The int constant
        message: 'API Error Occurred',
        body: null,
      );
      when(() => mockHttpClientManager.getAPI(
            apiURL: any(named: 'apiURL'),
            header: any(named: 'header'),
          )).thenAnswer((_) async => mockApiResponse);

      // Act
      final result = await dataSource.getTotalTeamMembers();

      // Assert
      expect(result.status, RequestStatus.FAILURE);
      expect(result.body, isNull);
      // The message in RequestStatus comes from ApiResponseWrapper's logic,
      // which might use the message from APIResponseStatusModel or a default.
      // Based on ApiResponseWrapper, it should propagate the message.
      expect(result.message, 'API Error Occurred');
    });

    test('should return RequestStatus.FAILURE with generic message when WebHttpClientManager throws an exception',
        () async {
      // Arrange
      when(() => mockHttpClientManager.getAPI(
            apiURL: any(named: 'apiURL'),
            header: any(named: 'header'),
          )).thenThrow(Exception('Network error'));

      // Act
      final result = await dataSource.getTotalTeamMembers();

      // Assert
      expect(result.status, RequestStatus.FAILURE);
      expect(result.body, isNull);
      expect(result.message, 'Something Went Wrong'); // Default catch-all message
    });
  });

  // --- getFilterItems Tests ---
  group('getFilterItems', () {
    final tScoreCardFilterJson = {
      "minMaxValues": {"minAchieved": 0, "maxAchieved": 100},
      "sortingData": [
        {"sortId": 0, "sortName": "Default"}
      ],
      "financialYearSummaries": [
        {
          "yearId": 2023,
          "financialYear": "2023-2024",
          "totalIncentiveAmount": 5000.0 // Ensure type matches model (double vs int)
        }
      ],
      "userIncentives": []
    };
    final tScoreCardFilterModel = ScoreCardFilter.fromJson(tScoreCardFilterJson);

    test('should return RequestStatus.SUCCESS with ScoreCardFilter when the call is successful', () async {
      // Arrange
      final mockApiResponse = APIResponseStatusModel<ScoreCardFilter>(
        status: APIResponseStatusModel.success,
        message: 'Success',
        body: tScoreCardFilterJson, // Parsed JSON
      );
      when(() => mockHttpClientManager.getAPI(
            apiURL: ApiEndpoints.scorecardFilterData,
            header: any(named: 'header'),
          )).thenAnswer((_) async => mockApiResponse);

      // Act
      final result = await dataSource.getFilterItems();

      // Assert
      expect(result.status, RequestStatus.SUCCESS);
      expect(result.body, isA<ScoreCardFilter>());
      expect(result.body?.minMaxValues.maxAchieved, tScoreCardFilterModel.minMaxValues.maxAchieved);
      verify(() => mockHttpClientManager.getAPI(
            apiURL: ApiEndpoints.scorecardFilterData,
            header: tDummyHeaders,
          )).called(1);
    });

    test('should return RequestStatus.FAILURE when the API call returns failure status', () async {
      // Arrange
      final mockApiResponse = APIResponseStatusModel<ScoreCardFilter>(
        status: APIResponseStatusModel.failure,
        message: 'Filter API Error',
        body: null,
      );
      when(() => mockHttpClientManager.getAPI(
            apiURL: any(named: 'apiURL'),
            header: any(named: 'header'),
          )).thenAnswer((_) async => mockApiResponse);

      // Act
      final result = await dataSource.getFilterItems();

      // Assert
      expect(result.status, RequestStatus.FAILURE);
      expect(result.body, isNull);
      expect(result.message, 'Filter API Error');
    });
  });

  // --- getListing Tests ---
  group('getListing', () {
    // The API likely returns a map with a key like 'userIncentives'
    // This tUserIncentiveListJson is the value of APIResponseStatusModel.body
    final tUserIncentiveListJson = {
      "userIncentives": [
        {
          "year": "2023",
          "month": "Jan",
          "teamRank": 1,
          "rankDifference": 0,
          "allIndiaRank": 5,
          "target": 100,
          "achieved": 100,
          "incentiveAmount": 1000.0
        }
      ]
    };
    // The actual list of UserIncentive objects after parsing
    final tUserIncentiveList = UserIncentive.fromList(tUserIncentiveListJson['userIncentives'] as List);
    final tUseCaseRequestModel = UseCaseRequestModel(body: jsonEncode({'yearId': 2023}));

    test('should return RequestStatus.SUCCESS with List<UserIncentive> when the call is successful', () async {
      // Arrange
      final mockApiResponse = APIResponseStatusModel<List<UserIncentive>>(
        // The body type is dynamic, but ApiResponseWrapper's decode handles it
        status: APIResponseStatusModel.success,
        message: 'Success',
        body: tUserIncentiveListJson, // The Map which contains the list
      );
      when(() => mockHttpClientManager.postAPI(
            apiURL: ApiEndpoints.scorecardListing,
            header: any(named: 'header'),
            body: any(named: 'body'),
          )).thenAnswer((_) async => mockApiResponse);

      // Act
      final result = await dataSource.getListing(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result.status, RequestStatus.SUCCESS);
      expect(result.body, isA<List<UserIncentive>>());
      expect(result.body?.length, 1);
      expect(result.body?.first.year, tUserIncentiveList.first.year);
      verify(() => mockHttpClientManager.postAPI(
            apiURL: ApiEndpoints.scorecardListing,
            header: tDummyHeaders,
            body: tUseCaseRequestModel.body,
          )).called(1);
    });

    test('should return RequestStatus.FAILURE when the API call returns failure status', () async {
      // Arrange
      final mockApiResponse = APIResponseStatusModel<List<UserIncentive>>(
        status: APIResponseStatusModel.failure,
        message: 'Listing API Error',
        body: null,
      );
      when(() => mockHttpClientManager.postAPI(
            apiURL: any(named: 'apiURL'),
            header: any(named: 'header'),
            body: any(named: 'body'),
          )).thenAnswer((_) async => mockApiResponse);

      // Act
      final result = await dataSource.getListing(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result.status, RequestStatus.FAILURE);
      expect(result.body, isNull);
      expect(result.message, 'Listing API Error');
    });
  });
}
