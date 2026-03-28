import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

// Framework and Core App Imports
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

// Feature Specific Imports
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/repositories/my_scorecard_repo.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/scorecard_filter_items_uc.dart';

// Mocks
class MockMyScorecardRepo extends Mock implements MyScorecardRepo {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

class MockScoreCardFilter extends Mock implements ScoreCardFilter {} // For complex mock

void main() {
  late ScorecardFilterItemsUc usecase;
  late MockMyScorecardRepo mockMyScorecardRepo;

  setUpAll(() {
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockMyScorecardRepo = MockMyScorecardRepo();
    usecase = ScorecardFilterItemsUc(myScorecardRepo: mockMyScorecardRepo);
  });

  // Prepare a test ScoreCardFilter model instance
  final tScoreCardFilterModel = ScoreCardFilter(
    minMaxValues: MinMaxValues(minAchieved: 0, maxAchieved: 100),
    sortingData: [SortingData(sortId: 1, filterData: 'By Name')],
    financialYearSummaries: [
      FinancialYearSummary(yearId: 2023, financialYear: '2023-24', totalIncentiveAmount: 5000.0)
    ],
    userIncentives: [], // Assuming this can be empty
  );
  // Or use the mock: final tScoreCardFilterModel = MockScoreCardFilter();

  final tParams = UseCaseRequestModel(); // Default params as used in the cubit

  test('should get scorecard filter items from the repository', () async {
    // Arrange
    when(() => mockMyScorecardRepo.getFilterItems()).thenAnswer((_) async => Right(tScoreCardFilterModel));

    // Act
    final result = await usecase.call(params: tParams);

    // Assert
    expect(result, Right(tScoreCardFilterModel));
    verify(() => mockMyScorecardRepo.getFilterItems()).called(1);
    verifyNoMoreInteractions(mockMyScorecardRepo);
  });

  test('should return a Failure when the repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server Error fetching filter items');
    when(() => mockMyScorecardRepo.getFilterItems()).thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await usecase.call(params: tParams);

    // Assert
    expect(result, const Left(tFailure));
    verify(() => mockMyScorecardRepo.getFilterItems()).called(1);
    verifyNoMoreInteractions(mockMyScorecardRepo);
  });
}
