import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mocktail/mocktail.dart' as tail;
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart'; // For RangeValues and ValueNotifier

// Framework and Core App Imports
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

// Feature Specific Imports
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/entities/scorecard_list_entity.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/scorecard_list_uc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_list/scorecard_list_bloc.dart';

// Mocks
class MockScorecardListUc extends Mock implements ScorecardListUc {}

class MockUserIncentive extends Mock implements UserIncentive {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

class MockScoreCardListEntity extends Mock implements ScoreCardListEntity {} // For argThat

void main() {
  late ScorecardListBloc scorecardListBloc;
  late MockScorecardListUc mockScorecardListUc;

  setUpAll(() {
    tail.registerFallbackValue(MockUseCaseRequestModel());
    tail.registerFallbackValue(MockScoreCardListEntity()); // For verifying entity in params
  });

  setUp(() {
    mockScorecardListUc = MockScorecardListUc();
    scorecardListBloc = ScorecardListBloc(scorecardListUc: mockScorecardListUc);
  });

  tearDown(() {
    scorecardListBloc.close();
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
  ];
  // Or use mocks: final tUserIncentiveList = [MockUserIncentive()];

  const tErrorMessage = 'Server Error';
  final tServerFailure = ServerFailure(tErrorMessage);

  // Helper to create ScoreCardListEntity based on current BLoC state for verification
  ScoreCardListEntity createExpectedEntity(ScorecardListBloc bloc) {
    return ScoreCardListEntity(
      yearId: bloc.selectedYearId.value,
      minAchieved: bloc.filterVars.selectedRangeValues.value.start.toInt(),
      maxAchieved: bloc.filterVars.selectedRangeValues.value.end.toInt(),
      sortId: bloc.filterVars.selectedSortId.value,
    );
  }

  UseCaseRequestModel createExpectedParams(ScorecardListBloc bloc) {
    final entity = createExpectedEntity(bloc);
    return UseCaseRequestModel(body: jsonEncode(entity.toJson()));
  }

  group('ScorecardListBloc', () {
    test('initial state is ScorecardListState(status: BlocStatus.initial) with default filter values', () {
      expect(scorecardListBloc.state, const ScorecardListState(status: BlocStatus.initial));
      expect(scorecardListBloc.filterVars.selectedRangeValues.value, const RangeValues(0, 100));
      expect(scorecardListBloc.filterVars.selectedSortId.value, 0);
      expect(scorecardListBloc.selectedYearId.value, 0);
    });

    group('GetListEvent', () {
      blocTest<ScorecardListBloc, ScorecardListState>(
        'emits [loading, success] when GetListEvent is added and use case returns data',
        build: () {
          // Capture the params to verify later if needed, or use argThat
          // when(() => mockScorecardListUc.call(params: tail.any(named: 'params'))).thenAnswer(
          // Answering<Future<Either<Failure, List<UserIncentive>>> Function()>(
          //     (_) async => Right(tUserIncentiveList)));
          return scorecardListBloc;
        },
        act: (bloc) => bloc.add(const GetListEvent()),
        expect: () => [
          const ScorecardListState(status: BlocStatus.loading),
          ScorecardListState(status: BlocStatus.success, userIncentiveList: tUserIncentiveList),
        ],
        verify: (bloc) {
          // bloc here is the instance from build()
          final expectedParams = createExpectedParams(bloc);
          verify(() => mockScorecardListUc.call(params: expectedParams));
          // params: argThat(tail.verify((UseCaseRequestModel model) => model.body == expectedParams.body))))
          // .called(1);
        },
      );

      blocTest<ScorecardListBloc, ScorecardListState>(
        'emits [loading, error] when GetListEvent is added and use case returns failure',
        build: () {
          // when(() => mockScorecardListUc.call(params: any(named: 'params')))
          //     .thenAnswer((_) async => Left(tServerFailure));
          return scorecardListBloc;
        },
        act: (bloc) => bloc.add(const GetListEvent()),
        expect: () => [
          const ScorecardListState(status: BlocStatus.loading),
          const ScorecardListState(status: BlocStatus.error, errorMsg: tErrorMessage),
        ],
        verify: (bloc) {
          final expectedParams = createExpectedParams(bloc);
          verify(() => mockScorecardListUc.call(params: expectedParams));
          // params: argThat((UseCaseRequestModel model) => model.body == expectedParams.body))).called(1);
        },
      );

      blocTest<ScorecardListBloc, ScorecardListState>(
        'emits [loading, error with generic message] when GetListEvent is added and use case throws an exception',
        build: () {
          // when(() => mockScorecardListUc.call(params: any(named: 'params'))).thenThrow(Exception('Unexpected error'));
          return scorecardListBloc;
        },
        act: (bloc) => bloc.add(const GetListEvent()),
        // IMPORTANT: The catch block in ScorecardListBloc has `state.copyWith(...)`
        // but it's NOT followed by an `emit.call(...)`.
        // So, if an exception occurs, the state will remain `loading`.
        expect: () => [
          const ScorecardListState(status: BlocStatus.loading),
          // Expected if bug fixed: const ScorecardListState(status: BlocStatus.error, errorMsg: 'Try Again Later'),
        ],
        verify: (bloc) {
          final expectedParams = createExpectedParams(bloc);
          verify(() => mockScorecardListUc.call(params: expectedParams));
          // params: argThat((UseCaseRequestModel model) => model.body == expectedParams.body))).called(1);
        },
      );

      // Test for filter changes affecting the use case call
      blocTest<ScorecardListBloc, ScorecardListState>(
        'uses updated filterVars and selectedYearId when GetListEvent is added after changes',
        build: () {
          // when(() => mockScorecardListUc.call(params: any(named: 'params')))
          //     .thenAnswer((_) async => Right(tUserIncentiveList));
          return scorecardListBloc;
        },
        act: (bloc) {
          // Change filter values before adding the event
          bloc.selectedYearId.value = 2024;
          bloc.filterVars.selectedRangeValues.value = const RangeValues(10, 90);
          bloc.filterVars.selectedSortId.value = 1;
          bloc.add(const GetListEvent());
        },
        expect: () => [
          // The state before loading will be the initial state or the last emitted state.
          // Since act modifies properties then adds event, loading will be based on current state.
          const ScorecardListState(
              status:
                  BlocStatus.loading), // It will re-emit loading with current data (which is null initially for list)
          ScorecardListState(status: BlocStatus.success, userIncentiveList: tUserIncentiveList),
        ],
        verify: (bloc) {
          // `bloc` here is the one from `act` after modifications
          final expectedEntity = ScoreCardListEntity(
            yearId: 2024,
            minAchieved: 10,
            maxAchieved: 90,
            sortId: 1,
          );
          final expectedParams = UseCaseRequestModel(body: jsonEncode(expectedEntity.toJson()));
          verify(() => mockScorecardListUc.call(params: expectedParams));
          // params: argThat((UseCaseRequestModel model) => model.body == expectedParams.body))).called(1);
        },
      );
    });

    // Note: RangeOnChangeEvent is defined in scorecard_list_event.dart but not handled by the BLoC.
    // If it were meant to be handled, you'd add tests for it.
    // Example:
    // group('RangeOnChangeEvent', () {
    //   const tNewRange = RangeValues(10, 20);
    //   blocTest<ScorecardListBloc, ScorecardListState>(
    //     'should update rangeValues in state but not call use case directly',
    //     build: () => scorecardListBloc,
    //     act: (bloc) => bloc.add(const RangeOnChangeEvent(rangeValues: tNewRange)),
    //     expect: () => [
    //       // Assuming it updates some internal state or the main state's rangeValues
    //       // This depends on how you'd implement the handler for RangeOnChangeEvent
    //       // For example, if it just updates state.rangeValues:
    //       // const ScorecardListState(status: BlocStatus.initial, rangeValues: tNewRange),
    //     ],
    //     // verify: (_) {
    //     //   verifyNever(() => mockScorecardListUc.call(params: any(named: 'params')));
    //     // },
    //   );
    // });
  });
}
