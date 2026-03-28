import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/apply_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/apply_filter_data_usecase.dart';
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
  late ApplyFilterDataUseCase useCase;
  late MockLeaderboardRepo mockLeaderboardRepo;

  setUpAll(() {
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockLeaderboardRepo = MockLeaderboardRepo();
    useCase = ApplyFilterDataUseCase(leaderBoardRepository: mockLeaderboardRepo);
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

  final applyFilterDataEntity = ApplyFilterDataEntity(
      count: 10,
      records: leaderBoardRecords
  );
  // Or use mocks: final tUserIncentiveList = [MockUserIncentive(), MockUserIncentive()];


  final tParams = UseCaseRequestModel();

  test('Apply Filter Use Case - should get user incentive list from the repository', () async {
    // Arrange
    when(() => mockLeaderboardRepo.applyFilterDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => Right(applyFilterDataEntity));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, Right(applyFilterDataEntity));
    // Verify that getListing was called on the repository with the correct params
    verify(() => mockLeaderboardRepo.applyFilterDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockLeaderboardRepo);
  });

  test('Apply Filter Use Case - should return a Failure when the repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server Error fetching list');
    when(() => mockLeaderboardRepo.applyFilterDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, const Left(tFailure));
    verify(() => mockLeaderboardRepo.applyFilterDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockLeaderboardRepo);
  });
}
