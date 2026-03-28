import 'package:ceworkflow/app/feature/leaderboard/data/models/month_year_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/month_year_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/month_year_load_usecase.dart';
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
  late MonthYearUseCase useCase;
  late MockLeaderboardRepo mockLeaderboardRepo;

  setUpAll(() {
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockLeaderboardRepo = MockLeaderboardRepo();
    useCase = MonthYearUseCase(leaderBoardRepository: mockLeaderboardRepo);
  });

  final monthYearEntity = MonthYearEntity(
      monthYearList: [
        MonthYearResponseModel(monthyear: "Mar 2025"),
        MonthYearResponseModel(monthyear: "Feb 2025"),
      ]
  );
  // Or use mocks: final tUserIncentiveList = [MockUserIncentive(), MockUserIncentive()];


  final tParams = UseCaseRequestModel();

  test('Month Year Use Case - should get user incentive list from the repository', () async {
    // Arrange
    when(() => mockLeaderboardRepo.monthYearDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => Right(monthYearEntity));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, Right(monthYearEntity));
    // Verify that getListing was called on the repository with the correct params
    verify(() => mockLeaderboardRepo.monthYearDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockLeaderboardRepo);
  });

  test('Month Year Use Case - should return a Failure when the repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server Error fetching list');
    when(() => mockLeaderboardRepo.monthYearDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, const Left(tFailure));
    verify(() => mockLeaderboardRepo.monthYearDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockLeaderboardRepo);
  });
}
