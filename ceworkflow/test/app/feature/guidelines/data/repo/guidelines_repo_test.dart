import 'dart:io'; // For SocketException
import 'package:ceworkflow/app/feature/guidelines/data/data_source/guidelines_data_source.dart';
import 'package:ceworkflow/app/feature/guidelines/data/repository/guidelines_repository_impl.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/errors/exception.dart';


// Mocks
class MockGuidelinesDataSource extends Mock implements GuidelinesDataSource {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

void main() {
  late GuidelinesRepositoryImpl repository;
  late MockGuidelinesDataSource mockGuidelinesDataSource;

  setUpAll(() {
    // Register fallback values for any types used with mocktail's `any()`
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockGuidelinesDataSource = MockGuidelinesDataSource();
    repository = GuidelinesRepositoryImpl(guidelinesDataSource: mockGuidelinesDataSource);
  });

  // --- Guidelines Tests ---
  group('Guidelines Repository', () {
    final String htmlContent = '''
    <!DOCTYPE html>
    <html>
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Flutter WebView</title>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="p-4">
      <h1 class="text-primary">Hello Bootstrap</h1>
      <p>This is loaded from a Flutter string with Bootstrap styles.</p>
      <button class="btn btn-success">Click Me</button>
    </body>
    </html>
  ''';
    final guidelinesEntity = GuidelinesEntity(body: htmlContent);
    final tUseCaseRequestModel = MockUseCaseRequestModel(); // Use the mock
    const String tErrorMessage = 'Guidelines Error';

    test('Guidelines Repository - should return List<GuidelinesResponseModel> when the call to data source is successful', () async {
      // Arrange
      when(() => mockGuidelinesDataSource.getGuidelinesData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.SUCCESS, '', guidelinesEntity));

      // Act
      final result = await repository.guidelinesDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, Right(guidelinesEntity));
      verify(() => mockGuidelinesDataSource.getGuidelinesData(useCaseRequestModel: tUseCaseRequestModel)).called(1);
    });

    test('Guidelines Repository - should return Error failure when the call to data source is unsuccessful', () async {
      // Arrange
      when(() => mockGuidelinesDataSource.getGuidelinesData(useCaseRequestModel: tUseCaseRequestModel))
          .thenAnswer((_) async => RequestStatus(RequestStatus.FAILURE, tErrorMessage, null));

      // Act
      final result = await repository.guidelinesDataLoad(useCaseRequestModel: tUseCaseRequestModel);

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

    test('Guidelines Repository - should return ServerFailure when the data source throws a ServerException', () async {
      // Arrange
      when(() => mockGuidelinesDataSource.getGuidelinesData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(ServerException());

      // Act
      final result = await repository.guidelinesDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ServerFailure('An error has occurred')));
    });

    test('Guidelines Repository - should return ConnectionFailure when the data source throws a SocketException', () async {
      // Arrange
      when(() => mockGuidelinesDataSource.getGuidelinesData(useCaseRequestModel: tUseCaseRequestModel))
          .thenThrow(const SocketException('Failed to connect'));

      // Act
      final result = await repository.guidelinesDataLoad(useCaseRequestModel: tUseCaseRequestModel);

      // Assert
      expect(result, const Left(ConnectionFailure('Failed to connect to the network')));

      verify(() => mockGuidelinesDataSource.getGuidelinesData(useCaseRequestModel: tUseCaseRequestModel)).called(1);
    });
  });
}