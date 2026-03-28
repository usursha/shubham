import 'package:ceworkflow/app/core/common_strings.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/load_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/load_filter_data_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

// Framework and Core App Imports
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

// Feature Specific Imports

// Mocks
class MockLeaderboardRepo extends Mock implements LeaderBoardRepository {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

// class MockUserIncentive extends Mock implements UserIncentive {}

void main() {
  late LoadFilterDataUseCase useCase;
  late MockLeaderboardRepo mockLeaderboardRepo;

  setUpAll(() {
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockLeaderboardRepo = MockLeaderboardRepo();
    useCase = LoadFilterDataUseCase(leaderBoardRepository: mockLeaderboardRepo);
  });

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
  // Or use mocks: final tUserIncentiveList = [MockUserIncentive(), MockUserIncentive()];


  final tParams = UseCaseRequestModel();

  test('Load Filter Use Case - should get user incentive list from the repository', () async {
    // Arrange
    when(() => mockLeaderboardRepo.loadFilterDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => Right(loadFilterDataEntity));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, Right(loadFilterDataEntity));
    // Verify that getListing was called on the repository with the correct params
    verify(() => mockLeaderboardRepo.loadFilterDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockLeaderboardRepo);
  });

  test('Load Filter Use Case - should return a Failure when the repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server Error fetching list');
    when(() => mockLeaderboardRepo.loadFilterDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, const Left(tFailure));
    verify(() => mockLeaderboardRepo.loadFilterDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockLeaderboardRepo);
  });
}
