import 'package:ceworkflow/app/feature/scorecard/data/models/scorecard_response_model.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/repository/scorecard_repository.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/use_cases/scorecard_load_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'dart:convert'; // For jsonEncode if testing params body

// Framework and Core App Imports
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

// Feature Specific Imports

// Mocks
class MockMyScorecardRepo extends Mock implements ScoreCardRepository {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

// class MockUserIncentive extends Mock implements UserIncentive {}

void main() {
  late ScoreCardUseCase useCase;
  late MockMyScorecardRepo mockMyScorecardRepo;

  setUpAll(() {
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockMyScorecardRepo = MockMyScorecardRepo();
    useCase = ScoreCardUseCase(scoreCardRepository: mockMyScorecardRepo);
  });

  final scorecardEntity = ScoreCardEntity(
      scorecardList: [
        ScoreCardResponseModel(
            id: 1,
            title: "Financial Year: 2024-2025",
            financialYearData: [
              FinancialYearData(
                monthName: "February",
                year: 2025,
                target: 106,
                achieved: 103,
                rank: 16,
                incentiveAmount: 0.0,
                totalIncentiveAmount: 0.0,
                consistencyBonusAmount: 0.0,
              )
            ]
        )
      ]
  );
  // Or use mocks: final tUserIncentiveList = [MockUserIncentive(), MockUserIncentive()];


  final tParams = UseCaseRequestModel();

  test('Scorecard Use Case - should get user incentive list from the repository', () async {
    // Arrange
    when(() => mockMyScorecardRepo.scoreCardDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => Right(scorecardEntity));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, Right(scorecardEntity));
    // Verify that getListing was called on the repository with the correct params
    verify(() => mockMyScorecardRepo.scoreCardDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockMyScorecardRepo);
  });

  test('Scorecard Use Case - should return a Failure when the repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server Error fetching list');
    when(() => mockMyScorecardRepo.scoreCardDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, const Left(tFailure));
    verify(() => mockMyScorecardRepo.scoreCardDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockMyScorecardRepo);
  });
}
