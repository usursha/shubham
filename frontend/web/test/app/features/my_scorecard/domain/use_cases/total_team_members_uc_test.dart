import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

// Framework and Core App Imports (ensure these paths are correct for your project)
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart'; // For UseCaseRequestModel

// Feature Specific Imports (ensure these paths are correct)
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/total_team_members_uc.dart';

// Mocks
class MockMyScorecardRepo extends Mock implements MyScorecardRepo {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {} // If params are complex

class MockTotalTeamMembers extends Mock implements TotalTeamMembers {}

void main() {
  late TotalTeamMembersUc usecase;
  late MockMyScorecardRepo mockMyScorecardRepo;

  setUpAll(() {
    // Register fallback value for UseCaseRequestModel if it's used with any()
    // and has a non-primitive type or complex constructor.
    // For this use case, params is a simple UseCaseRequestModel(),
    // but it's good practice if it were more complex.
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockMyScorecardRepo = MockMyScorecardRepo();
    usecase = TotalTeamMembersUc(myScorecardRepo: mockMyScorecardRepo);
  });

  final tTotalTeamMembersModel = TotalTeamMembers(teamCount: "10", totalCount: "100");
  // Or use the mock: final tTotalTeamMembersModel = MockTotalTeamMembers();

  final tParams = UseCaseRequestModel(); // Default params as used in the cubit

  test('should get total team members from the repository', () async {
    // Arrange
    // Stub the repository call to return a Right(tTotalTeamMembersModel)
    when(() => mockMyScorecardRepo.totalTeamMembers()).thenAnswer((_) async => Right(tTotalTeamMembersModel));

    // Act
    // Call the use case
    final result = await usecase.call(params: tParams);

    // Assert
    // Expect the result to be the same Right(tTotalTeamMembersModel)
    expect(result, Right(tTotalTeamMembersModel));
    // Verify that the totalTeamMembers method was called on the repository
    verify(() => mockMyScorecardRepo.totalTeamMembers()).called(1);
    // Verify that no other methods were called on the repository
    verifyNoMoreInteractions(mockMyScorecardRepo);
  });

  test('should return a Failure when the repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server Error');
    when(() => mockMyScorecardRepo.totalTeamMembers()).thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await usecase.call(params: tParams);

    // Assert
    expect(result, const Left(tFailure));
    verify(() => mockMyScorecardRepo.totalTeamMembers()).called(1);
    verifyNoMoreInteractions(mockMyScorecardRepo);
  });
}
