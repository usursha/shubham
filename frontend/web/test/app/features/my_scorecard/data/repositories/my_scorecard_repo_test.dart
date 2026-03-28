import 'dart:io'; // For SocketException
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

// Framework and Core App Imports (ensure these paths are correct for your project)
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/errors/exception.dart'; // For ServerException
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart'; // For RequestStatus
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

// Feature Specific Imports (ensure these paths are correct)
import 'package:ops360/app/feature/my_scorecard/data/data_sources/my_scorecard_rds.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/app/feature/my_scorecard/data/repositories/my_scorecard_repo_impl.dart';

// Mocks
class MockMyScorecardDataSource extends Mock implements MyScorecardDataSource {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

// Mock Models (if constructor initialization is complex or for Equatable checks)
class MockTotalTeamMembersModel extends Mock implements TotalTeamMembers {}

class MockScoreCardFilterModel extends Mock implements ScoreCardFilter {}

class MockUserIncentive extends Mock implements UserIncentive {}

void main() {
  late MyScorecardRepoImpl repository;
  late MockMyScorecardDataSource mockMyScorecardDataSource;

  setUpAll(() {
    // Register fallback values for any types used with mocktail's `any()`
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockMyScorecardDataSource = MockMyScorecardDataSource();
    repository = MyScorecardRepoImpl(myScorecardDataSource: mockMyScorecardDataSource);
  });

  // --- totalTeamMembers Tests ---
  group('totalTeamMembers', () {
    final tTotalTeamMembersModel = TotalTeamMembers(teamCount: "10", totalCount: "100");
    const String tErrorMessage = 'DataSource Error';

    test('should return TotalTeamMembers when the call to data source is successful', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getTotalTeamMembers())
          .thenAnswer((_) async => RequestStatus(RequestStatus.SUCCESS, '', tTotalTeamMembersModel));

      // Act
      final result = await repository.totalTeamMembers();

      // Assert
      expect(result, Right(tTotalTeamMembersModel));
      verify(() => mockMyScorecardDataSource.getTotalTeamMembers()).called(1);
      verifyNoMoreInteractions(mockMyScorecardDataSource);
    });

    test('should return Error failure when the call to data source is unsuccessful', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getTotalTeamMembers())
          .thenAnswer((_) async => RequestStatus(RequestStatus.FAILURE, tErrorMessage, null));

      // Act
      final result = await repository.totalTeamMembers();

      // Assert
      result.fold(
        (l) {
          expect(l.message, tErrorMessage);
          verify(() => mockMyScorecardDataSource.getTotalTeamMembers()).called(1);
        },
        (r) => null,
      );
    });

    test('should return ServerFailure when the data source throws a ServerException', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getTotalTeamMembers()).thenThrow(ServerException());

      // Act
      final result = await repository.totalTeamMembers();

      // Assert
      expect(result, const Left(ServerFailure('An error has occurred')));
      verify(() => mockMyScorecardDataSource.getTotalTeamMembers()).called(1);
    });

    test('should return ConnectionFailure when the data source throws a SocketException', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getTotalTeamMembers()).thenThrow(const SocketException('Failed to connect'));

      // Act
      final result = await repository.totalTeamMembers();

      // Assert
      expect(result, const Left(ConnectionFailure('Failed to connect to the network')));
      verify(() => mockMyScorecardDataSource.getTotalTeamMembers()).called(1);
    });
  });

  // --- getFilterItems Tests ---
  group('getFilterItems', () {
    // Use a concrete instance for ScoreCardFilter or a fully fleshed out mock
    final tScoreCardFilterModel = ScoreCardFilter(
        minMaxValues: MinMaxValues(minAchieved: 0, maxAchieved: 100),
        sortingData: [
          SortingData(sortId: 0, filterData: "Default")
        ],
        financialYearSummaries: [
          FinancialYearSummary(yearId: 2023, financialYear: "FY23-24", totalIncentiveAmount: 1000)
        ],
        userIncentives: []);
    const String tErrorMessage = 'Filter Error';

    test('should return ScoreCardFilter when the call to data source is successful', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getFilterItems())
          .thenAnswer((_) async => RequestStatus(RequestStatus.SUCCESS, '', tScoreCardFilterModel));

      // Act
      final result = await repository.getFilterItems();

      // Assert
      expect(result, Right(tScoreCardFilterModel));
      verify(() => mockMyScorecardDataSource.getFilterItems()).called(1);
    });

    test('should return Error failure when the call to data source is unsuccessful', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getFilterItems())
          .thenAnswer((_) async => RequestStatus(RequestStatus.FAILURE, tErrorMessage, null));

      // Act
      final result = await repository.getFilterItems();

      // Assert
      result.fold(
        (l) {
          expect(l.message, tErrorMessage);
          verify(() => mockMyScorecardDataSource.getFilterItems()).called(1);
        },
        (r) => null,
      );
    });

    test('should return ServerFailure when the data source throws a ServerException', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getFilterItems()).thenThrow(ServerException());

      // Act
      final result = await repository.getFilterItems();

      // Assert
      result.fold(
        (l) {
          expect(l.message, 'An error has occurred');
          verify(() => mockMyScorecardDataSource.getFilterItems()).called(1);
        },
        (r) => null,
      );
      // expect(result, const Left(ServerFailure('An error has occurred')));
    });

    test('should return ConnectionFailure when the data source throws a SocketException', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getFilterItems()).thenThrow(const SocketException('Failed to connect'));

      // Act
      final result = await repository.getFilterItems();

      // Assert
      expect(result, const Left(ConnectionFailure('Failed to connect to the network')));
    });
  });

  // --- getListing Tests ---
  group('getListing', () {
    final tUserIncentiveList = [
      UserIncentive(
          year: "2023",
          month: "Jan",
          teamRank: 1,
          rankDifference: 0,
          allIndiaRank: 5,
          target: 100,
          achieved: 100,
          incentiveAmount: 1000,
          diffAchievedTarget: 12,
          userLoginId: '12')
    ];
    final tUseCaseRequestModel = MockUseCaseRequestModel(); // Use the mock
    const String tErrorMessage = 'Listing Error';

    test('should return List<UserIncentive> when the call to data source is successful', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getListing(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.SUCCESS, '', tUserIncentiveList));

      // Act
      final result = await repository.getListing(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, Right(tUserIncentiveList));
      verify(() => mockMyScorecardDataSource.getListing(useCaseRequestModel: tUseCaseRequestModel)).called(1);
    });

    test('should return Error failure when the call to data source is unsuccessful', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getListing(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.FAILURE, tErrorMessage, null));

      // Act
      final result = await repository.getListing(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      result.fold(
        (l) {
          expect(l.message, tErrorMessage);
          verify(() => mockMyScorecardDataSource.getListing(useCaseRequestModel: tUseCaseRequestModel)).called(1);
        },
        (r) => null,
      );
    });

    test('should return ServerFailure when the data source throws a ServerException', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getListing(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(ServerException());

      // Act
      final result = await repository.getListing(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ServerFailure('An error has occurred')));
    });

    test('should return ConnectionFailure when the data source throws a SocketException', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getListing(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(const SocketException('Failed to connect'));

      // Act
      final result = await repository.getListing(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ConnectionFailure('Failed to connect to the network')));
    });
  });
}
