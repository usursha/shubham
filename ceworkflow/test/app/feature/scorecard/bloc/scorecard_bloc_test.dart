import 'package:bloc_test/bloc_test.dart';
import 'package:ceworkflow/app/feature/scorecard/data/models/scorecard_response_model.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/use_cases/scorecard_load_usecase.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/bloc/scorecard_bloc.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/bloc/scorecard_event.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/bloc/scorecard_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetScoreCardUseCase extends Mock implements ScoreCardUseCase {}
class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

void main() {
  late MockGetScoreCardUseCase mockGetScoreCard;
  late ScoreCardBloc bloc;

  setUpAll((){
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockGetScoreCard = MockGetScoreCardUseCase();
    bloc = ScoreCardBloc(scoreCardUseCase: mockGetScoreCard);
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

  test('Scorecard Bloc - initial state is ScoreCardInitial', () {
    expect(bloc.state, ScoreCardState(status: BlocStatus.initial));
  });

  blocTest<ScoreCardBloc, ScoreCardState>(
    'Scorecard Bloc - emits [Loading, Loaded] on successful fetch',
    build: () {
      when(() => mockGetScoreCard.call(params: any(named: 'params')))
            .thenAnswer((_) async => Right(scorecardEntity));
        return bloc;
      },
    act: (bloc) => bloc.add(ScoreCardLoadEvent()),
    expect: () => [
      ScoreCardState(status: BlocStatus.loading),
      ScoreCardState(status: BlocStatus.success,scoreCardEntity: scorecardEntity),
    ],
  );

  blocTest<ScoreCardBloc, ScoreCardState>(
    'Scorecard Bloc - emits [Loading, Error] on failure',
    build: () {
      when(() => mockGetScoreCard.call(params: any(named: 'params')))
          .thenAnswer((_) async => Left(ServerFailure("Error")));
      return bloc;
    },
    act: (bloc) => bloc.add(ScoreCardLoadEvent()),
    expect: () => [
      ScoreCardState(status: BlocStatus.loading),
      ScoreCardState(status: BlocStatus.error,errorMsg: "Error",scoreCardEntity: null),
    ],
  );
}
