import 'package:bloc_test/bloc_test.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/guidelines/domain/use_cases/guidelines_load_usecase.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/bloc/guidelines_bloc.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/bloc/guidelines_event.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/bloc/guidelines_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetGuidelinesUseCase extends Mock implements GuidelinesUseCase {}
class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

void main() {
  late MockGetGuidelinesUseCase mockGetGuidelines;
  late GuidelinesBloc bloc;

  setUpAll((){
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockGetGuidelines = MockGetGuidelinesUseCase();
    bloc = GuidelinesBloc(guidelinesUseCase: mockGetGuidelines);
  });

  final tUseCaseRequestModel = UseCaseRequestModel();
  const tServerFailureMessage = "Something went wrong";
  const tServerFailure = ServerFailure(tServerFailureMessage);
  final tException = Exception(tServerFailureMessage);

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

  test('initial state is GuidelinesInitial', () {
    expect(bloc.state, GuidelinesState(status: BlocStatus.initial));
  });

  /// Guidelines Success Test Case
  blocTest<GuidelinesBloc, GuidelinesState>(
    'mockGetGuidelines - emits [Loading, Loaded] on successful fetch',
    build: () {
      when(() => mockGetGuidelines.call(params: any(named: 'params')))
            .thenAnswer((_) async => Right(guidelinesEntity));
        return bloc;
      },
    act: (bloc) => bloc.add(GuidelinesLoadEvent()),
    expect: () => [
      GuidelinesState(status: BlocStatus.loading),
      GuidelinesState(status: BlocStatus.success,guidelinesEntity: guidelinesEntity),
    ],
    verify: (bloc) async
    {
      var res = await bloc.guidelinesUseCase.call(params: tUseCaseRequestModel);
      res.fold(
              (fail) => verifyNever(() => fail.message.isNotEmpty,),
              (res) => expect(res, guidelinesEntity)
      );
      verify(() => mockGetGuidelines.call(params: tUseCaseRequestModel)).called(1);
    }
  );

  /// Guidelines Failure Test Case
  blocTest<GuidelinesBloc, GuidelinesState>(
    'mockGetGuidelines - emits [Loading, Error] on failure',
    build: () {
      when(() => mockGetGuidelines.call(params: any(named: 'params')))
          .thenAnswer((_) async => Left(tServerFailure));
      return bloc;
    },
    act: (bloc) => bloc.add(GuidelinesLoadEvent()),
    expect: () => [
      GuidelinesState(status: BlocStatus.loading),
      GuidelinesState(status: BlocStatus.error,errorMsg: tServerFailureMessage,guidelinesEntity: null),
    ],
    verify: (bloc) async
    {
      var res = await bloc.guidelinesUseCase.call(params: tUseCaseRequestModel);
      res.fold(
              (fail) => expect(fail, tServerFailure),
              (res) => verifyNever(() => guidelinesEntity),
      );
      verify(() => mockGetGuidelines.call(params: tUseCaseRequestModel)).called(1);
    }
  );

  /// Guidelines Exception Test Case
  blocTest<GuidelinesBloc, GuidelinesState>(
      'Guidelines Exception Test Case - mockGetGuidelines - emits [Loading, Error] on Exception',
      build: () {
        when(() => mockGetGuidelines.call(params: any(named: 'params')))
            .thenThrow((_) async => Left(tException));
        return bloc;
      },
      act: (bloc) => bloc.add(GuidelinesLoadEvent()),
      expect: () => [
        GuidelinesState(status: BlocStatus.loading),
      ],
      verify: (bloc) {
        verify(() => mockGetGuidelines.call(params: any(named: 'params'))).called(1);
      }
  );
}
