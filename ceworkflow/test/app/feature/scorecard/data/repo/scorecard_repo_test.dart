import 'dart:io'; // For SocketException
import 'package:ceworkflow/app/feature/scorecard/data/data_source/scorecard_data_source.dart';
import 'package:ceworkflow/app/feature/scorecard/data/models/scorecard_response_model.dart';
import 'package:ceworkflow/app/feature/scorecard/data/repository/scorecard_repository_impl.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';


// Mocks
class MockMyScorecardDataSource extends Mock implements ScoreCardDataSource {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

void main() {
  late ScoreCardRepositoryImpl repository;
  late MockMyScorecardDataSource mockMyScorecardDataSource;

  setUpAll(() {
    // Register fallback values for any types used with mocktail's `any()`
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockMyScorecardDataSource = MockMyScorecardDataSource();
    repository = ScoreCardRepositoryImpl(scoreCardDataSource: mockMyScorecardDataSource);
  });

  // --- Scorecard Listing Tests ---
  group('Scorecard Repository', () {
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
    final tUseCaseRequestModel = MockUseCaseRequestModel(); // Use the mock
    const String tErrorMessage = 'Listing Error';

    test('Scorecard Repository - should return List<ScoreCardResponseModel> when the call to data source is successful', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getScoreCardData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.SUCCESS, '', scorecardEntity));

      // Act
      final result = await repository.scoreCardDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, Right(scorecardEntity));
      verify(() => mockMyScorecardDataSource.getScoreCardData(useCaseRequestModel: tUseCaseRequestModel)).called(1);
    });

    test('Scorecard Repository - should return Error failure when the call to data source is unsuccessful', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getScoreCardData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.FAILURE, tErrorMessage, null));

      // Act
      final result = await repository.scoreCardDataLoad(useCaseRequestModel: tUseCaseRequestModel);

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

    test('Scorecard Repository - should return ServerFailure when the data source throws a ServerException', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getScoreCardData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(ServerException());

      // Act
      final result = await repository.scoreCardDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ServerFailure('An error has occurred')));
    });

    test('Scorecard Repository - should return ConnectionFailure when the data source throws a SocketException', () async {
      // Arrange
      when(() => mockMyScorecardDataSource.getScoreCardData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(const SocketException('Failed to connect'));

      // Act
      final result = await repository.scoreCardDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ConnectionFailure('Failed to connect to the network')));
    });
  });
}