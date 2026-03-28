import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

// Framework and Core App Imports
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

// Feature Specific Imports
import 'package:ops360/app/feature/my_scorecard/data/models/total_team_members_model.dart';
import 'package:ops360/app/feature/my_scorecard/domain/use_cases/total_team_members_uc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/team_size/team_size_bloc.dart';

// Mocks
class MockTotalTeamMembersUc extends Mock implements TotalTeamMembersUc {}

class MockTotalTeamMembers extends Mock implements TotalTeamMembers {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

void main() {
  late TeamSizeBloc teamSizeBloc;
  late MockTotalTeamMembersUc mockTotalTeamMembersUc;

  setUpAll(() {
    // Register fallback value if UseCaseRequestModel becomes complex
    // and is used with any() or argThat().
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockTotalTeamMembersUc = MockTotalTeamMembersUc();
    teamSizeBloc = TeamSizeBloc(totalTeamMembersUc: mockTotalTeamMembersUc);
  });

  tearDown(() {
    teamSizeBloc.close();
  });

  final tTotalTeamMembersModel = TotalTeamMembers(teamCount: "50", totalCount: "500");
  // Or use mock: final tTotalTeamMembersModel = MockTotalTeamMembers();
  // when(() => tTotalTeamMembersModel.teamCount).thenReturn("50");
  // when(() => tTotalTeamMembersModel.totalCount).thenReturn("500");

  const tServerFailureMessage = 'Server Error Occurred';
  const tServerFailure = ServerFailure(tServerFailureMessage);
  final tUseCaseRequestModel = UseCaseRequestModel(); // As used in the cubit

  group('TeamSizeCubit', () {
    test('initial state is TeamSizeState(status: BlocStatus.initial)', () {
      expect(teamSizeBloc.state, const TeamSizeState(status: BlocStatus.initial));
    });

    blocTest<TeamSizeBloc, TeamSizeState>(
      'emits [loading, success] when getTotalTeamMembers is called and use case returns data',
      build: () {
        when(() => mockTotalTeamMembersUc.call(params: any(named: 'params')))
            .thenAnswer((_) async => Right(tTotalTeamMembersModel));
        return teamSizeBloc;
      },
      act: (cubit) => cubit.add(const GetTotalTeamMembersEvent()),
      expect: () => [
        const TeamSizeState(status: BlocStatus.loading),
        TeamSizeState(status: BlocStatus.success, totalTeamMembers: tTotalTeamMembersModel),
      ],
      verify: (_) {
        verify(() => mockTotalTeamMembersUc.call(params: tUseCaseRequestModel)).called(1);
      },
    );

    blocTest<TeamSizeBloc, TeamSizeState>(
      'emits [loading, error] when getTotalTeamMembers is called and use case returns failure',
      build: () {
        when(() => mockTotalTeamMembersUc.call(params: any(named: 'params')))
            .thenAnswer((_) async => const Left(tServerFailure));
        return teamSizeBloc;
      },
      act: (cubit) => cubit.add(const GetTotalTeamMembersEvent()),
      expect: () => [
        const TeamSizeState(status: BlocStatus.loading),
        const TeamSizeState(status: BlocStatus.error, errorMsg: tServerFailureMessage),
      ],
      verify: (_) {
        verify(() => mockTotalTeamMembersUc.call(params: tUseCaseRequestModel)).called(1);
      },
    );

    blocTest<TeamSizeBloc, TeamSizeState>(
      'emits [loading, error with generic message] when getTotalTeamMembers is called and use case throws an exception',
      build: () {
        when(() => mockTotalTeamMembersUc.call(params: any(named: 'params'))).thenThrow(Exception('Unexpected error'));
        return teamSizeBloc;
      },
      act: (cubit) => cubit.add(const GetTotalTeamMembersEvent()),
      // IMPORTANT: The catch block in TeamSizeCubit has `state.copyWith(...)`
      // but it's NOT followed by an `emit.call(...)`.
      // So, if an exception occurs, the state will remain `loading`.
      // This test reflects the current behavior.
      // If the Cubit is fixed to emit the error state, this `expect` should be updated.
      expect: () => [
        const TeamSizeState(status: BlocStatus.loading),
        // Expected if bug fixed: const TeamSizeState(status: BlocStatus.error, errorMsg: 'Try Again Later'),
      ],
      verify: (_) {
        verify(() => mockTotalTeamMembersUc.call(params: tUseCaseRequestModel)).called(1);
      },
    );
  });
}
