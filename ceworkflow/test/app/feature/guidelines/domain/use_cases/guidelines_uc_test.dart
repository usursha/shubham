import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/repository/guidelines_repository.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/use_cases/guidelines_load_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

// Framework and Core App Imports
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

// Feature Specific Imports

// Mocks
class MockGuidelinesRepo extends Mock implements GuidelinesRepository {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

// class MockUserIncentive extends Mock implements UserIncentive {}

void main() {
  late GuidelinesUseCase useCase;
  late MockGuidelinesRepo mockGuidelinesRepo;

  setUpAll(() {
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockGuidelinesRepo = MockGuidelinesRepo();
    useCase = GuidelinesUseCase(guidelinesRepository: mockGuidelinesRepo);
  });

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

  final tParams = UseCaseRequestModel();

  test('Guidelines Use Case - should get user incentive list from the repository', () async {
    // Arrange
    when(() => mockGuidelinesRepo.guidelinesDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => Right(guidelinesEntity));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, Right(guidelinesEntity));
    // Verify that getListing was called on the repository with the correct params
    verify(() => mockGuidelinesRepo.guidelinesDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockGuidelinesRepo);
  });

  test('Guidelines Use Case - should return a Failure when the repository call fails', () async {
    // Arrange
    const tFailure = ServerFailure('Server Error fetching list');
    when(() => mockGuidelinesRepo.guidelinesDataLoad(useCaseRequestModel: any(named: 'useCaseRequestModel')))
        .thenAnswer((_) async => const Left(tFailure));

    // Act
    final result = await useCase.call(params: tParams);

    // Assert
    expect(result, const Left(tFailure));
    verify(() => mockGuidelinesRepo.guidelinesDataLoad(useCaseRequestModel: tParams)).called(1);
    verifyNoMoreInteractions(mockGuidelinesRepo);
  });
}
