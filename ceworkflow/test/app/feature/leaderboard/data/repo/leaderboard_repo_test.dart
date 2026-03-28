import 'dart:io'; // For SocketException
import 'package:ceworkflow/app/core/common_strings.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/data_source/leaderboard_data_source.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/month_year_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/repository/leaderboard_repository_impl.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/apply_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/load_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/month_year_entity.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';


// Mocks
class MockLeaderBoardDataSource extends Mock implements LeaderBoardDataSource {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

void main() {
  late LeaderBoardRepositoryImpl repository;
  late MockLeaderBoardDataSource mockLeaderBoardDataSource;

  setUpAll(() {
    // Register fallback values for any types used with mocktail's `any()`
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockLeaderBoardDataSource = MockLeaderBoardDataSource();
    repository = LeaderBoardRepositoryImpl(leaderBoardDataSource: mockLeaderBoardDataSource);
  });

  final leaderBoardRecords = [
    LeaderBoardRecord(
        allIndiaRank: 1,
        rankChildren: [
          RankChild(
              srno: 1,
              fullName: "Jitendra Tiwari",
              target: 89,
              achieved: 89,
              differenceTarget: 0,
              incentiveAmount: "0",
              consistencyAmount: "0",
              reward: "0",
              location: "Lucknow, Uttarpradesh",
              reportsTo: "vishnu.kumar",
              profilePicture: "https://ops360uat.hitachi-payments.com/ops/gateway/feign-client/get-profile-picture-file/jitendra.tiwari"
          )
        ]
    )
  ];

  final monthYearEntity = MonthYearEntity(
      monthYearList: [
        MonthYearResponseModel(monthyear: "Mar 2025"),
        MonthYearResponseModel(monthyear: "Feb 2025"),
      ]
  );


  final applyFilterDataEntity = ApplyFilterDataEntity(
      count: 10,
      records: leaderBoardRecords
  );

  final sortList = [
    SortDataList(id: 1, sortData: CommonStrings().LeaderboardDefaultSort)
  ];

  final zoneList = [
    ZoneDataList(id: 1, zoneData: "East", userCount: 57)
  ];

  final stateList = [
    StateDtoList(id: 1, stateData: "Andhra Pradesh", userCount: 14)
  ];

  final cityList = [
    CityDataDtoList(id: 1, cityData: "Adcona Ponda", userCount: 110)
  ];

  final loadFilterDataEntity = LoadFilterDataEntity(
      sortDataList: sortList,
      zoneDataList: zoneList,
      stateDtoList: stateList,
      cityDataDtoList: cityList
  );


  // --- Leaderboard Month Year Repository Test Case ---
  group('Leaderboard Month Year Repository Test Case', () {

    final tUseCaseRequestModel = MockUseCaseRequestModel(); // Use the mock
    const String tErrorMessage = 'Leaderboard Month Year Error';

    test('Leaderboard Month Year Repository - should return Month Year Data when the call to data source is successful', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.getMonthYearData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.SUCCESS, '', monthYearEntity));

      // Act
      final result = await repository.monthYearDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, Right(monthYearEntity));
      verify(() => mockLeaderBoardDataSource.getMonthYearData(useCaseRequestModel: tUseCaseRequestModel)).called(1);
    });

    test('Leaderboard Month Year Repository - should return Error failure when the call to data source is unsuccessful', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.getMonthYearData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.FAILURE, tErrorMessage, null));

      // Act
      final result = await repository.monthYearDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      // expect(result, equals(Left(Error(tErrorMessage))));
      result.fold(
            (failure) {
          expect(failure, isA<Error>());
          expect((failure as Error).message, tErrorMessage);
        },
            (_) => fail('Expected a Left with Error, but got Right'),
      );

    });

    test('Leaderboard Month Year Repository - should return ServerFailure when the data source throws a ServerException', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.getMonthYearData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(ServerException());

      // Act
      final result = await repository.monthYearDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ServerFailure('An error has occurred')));
    });

    test('Leaderboard Month Year Repository - should return ConnectionFailure when the data source throws a SocketException', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.getMonthYearData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(const SocketException('Failed to connect'));

      // Act
      final result = await repository.monthYearDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ConnectionFailure('Failed to connect to the network')));
    });
  });

  // --- Leaderboard Load Filter Data Repository Test Case ---
  group('Leaderboard Load Filter Data Repository Test Case', () {

    final tUseCaseRequestModel = MockUseCaseRequestModel(); // Use the mock
    const String tErrorMessage = 'Leaderboard Load Filter Data Error';

    test('Leaderboard Load Filter Data Repository - should return Month Year Data when the call to data source is successful', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.loadFilterData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.SUCCESS, '', loadFilterDataEntity));

      // Act
      final result = await repository.loadFilterDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, Right(loadFilterDataEntity));
      verify(() => mockLeaderBoardDataSource.loadFilterData(useCaseRequestModel: tUseCaseRequestModel)).called(1);
    });

    test('Leaderboard Load Filter Data Repository - should return Error failure when the call to data source is unsuccessful', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.loadFilterData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.FAILURE, tErrorMessage, null));

      // Act
      final result = await repository.loadFilterDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      // expect(result, equals(Left(Error(tErrorMessage))));
      result.fold(
            (failure) {
          expect(failure, isA<Error>());
          expect((failure as Error).message, tErrorMessage);
        },
            (_) => fail('Expected a Left with Error, but got Right'),
      );
    });

    test('Leaderboard Load Filter Data Repository - should return ServerFailure when the data source throws a ServerException', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.loadFilterData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(ServerException());

      // Act
      final result = await repository.loadFilterDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ServerFailure('An error has occurred')));
    });

    test('Leaderboard Load Filter Data Repository - should return ConnectionFailure when the data source throws a SocketException', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.loadFilterData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(const SocketException('Failed to connect'));

      // Act
      final result = await repository.loadFilterDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ConnectionFailure('Failed to connect to the network')));
    });
  });

  // --- Leaderboard Apply Filter Data Repository Test Case ---
  group('Leaderboard Apply Filter Data Repository Test Case', () {

    final tUseCaseRequestModel = MockUseCaseRequestModel(); // Use the mock
    const String tErrorMessage = 'Leaderboard Apply Filter Data Error';

    test('Leaderboard Apply Filter Data Repository - should return Leaderboard Apply Filter Data when the call to data source is successful', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.applyFilterData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.SUCCESS, '', applyFilterDataEntity));

      // Act
      final result = await repository.applyFilterDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, Right(applyFilterDataEntity));
      verify(() => mockLeaderBoardDataSource.applyFilterData(useCaseRequestModel: tUseCaseRequestModel)).called(1);
    });

    test('Leaderboard Apply Filter Data Repository - should return Error failure when the call to data source is unsuccessful', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.applyFilterData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.FAILURE, tErrorMessage, null));

      // Act
      final result = await repository.applyFilterDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      // expect(result, equals(Left(Error(tErrorMessage))));
      result.fold(
            (failure) {
          expect(failure, isA<Error>());
          expect((failure as Error).message, tErrorMessage);
        },
            (_) => fail('Expected a Left with Error, but got Right'),
      );
    });

    test('Leaderboard Apply Filter Data Repository - should return ServerFailure when the data source throws a ServerException', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.applyFilterData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(ServerException());

      // Act
      final result = await repository.applyFilterDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ServerFailure('An error has occurred')));
    });

    test('Leaderboard Apply Filter Data Repository - should return ConnectionFailure when the data source throws a SocketException', () async {
      // Arrange
      when(() => mockLeaderBoardDataSource.applyFilterData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(const SocketException('Failed to connect'));

      // Act
      final result = await repository.applyFilterDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ConnectionFailure('Failed to connect to the network')));
    });
  });
}