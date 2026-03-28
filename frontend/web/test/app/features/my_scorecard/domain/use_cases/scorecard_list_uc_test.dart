import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'dart:convert'; // For jsonEncode if testing params body

// Framework and Core App Imports
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

// Feature Specific Imports
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/scorecard_list_uc.dart';
import 'package:ops360/app/feature/my_scorecard/domain/entities/scorecard_list_entity.dart'; // If params involve entity

// Mocks
class MockMyScorecardRepo extends Mock implements MyScorecardRepo {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

class MockUserIncentive extends Mock implements UserIncentive {}

void main() {
  late ScorecardListUc usecase;
  late MockMyScorecardRepo mockMyScorecardRepo;

  setUpAll(() {
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockMyScorecardRepo = MockMyScorecardRepo();
    usecase = ScorecardListUc(myScorecardRepo: mockMyScorecardRepo);
  });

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
        userLoginId: '1'),
    UserIncentive(
        year: "2023",
        month: "Feb",
        teamRank: 2,
        rankDifference: 1,
        allIndiaRank: 6,
        target: 100,
        achieved: 90,
        incentiveAmount: 800,
        diffAchievedTarget: 5,
        userLoginId: '2'),
  ];
  // Or use mocks: final tUserIncentiveList = [MockUserIncentive(), MockUserIncentive()];

  // Example of params that might be passed from the BLoC
  final tScoreCardListEntity = ScoreCardListEntity(
    yearId: 2023,
    minAchieved: 10,
    maxAchieved: 90,
    sortId: 1,
  );
  final tParams = UseCaseRequestModel(body: jsonEncode(tScoreCardListEntity.toJson()));

  test('should get user incentive list from the repository', () async {
    // Arrange
    when(() => mockMyScorecardRepo.getListing(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => Right(tUserIncentiveList));

    // Act
    final result = await usecase.call(params: tParams);

    // Assert
    expect(result, Right(tUserIncentiveList));
    // Verify that getListing was called on the repository with the correct params
    verify(() => mockMyScorecardRepo.getListing(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockMyScorecardRepo);
  });

  test('should return a Failure when the repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server Error fetching list');
    when(() => mockMyScorecardRepo.getListing(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await usecase.call(params: tParams);

    // Assert
    expect(result, const Left(tFailure));
    verify(() => mockMyScorecardRepo.getListing(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockMyScorecardRepo);
  });
}
