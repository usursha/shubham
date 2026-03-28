import 'package:bloc_test/bloc_test.dart';
import 'package:ceworkflow/app/core/common_strings.dart';
import 'package:ceworkflow/app/core/enums/leaderboard_filter_enum.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/month_year_response_model.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/apply_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/load_filter_data_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/entities/month_year_entity.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/apply_filter_data_usecase.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/load_filter_data_usecase.dart';
import 'package:ceworkflow/app/feature/leaderboard/domain/use_cases/month_year_load_usecase.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_event.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetMonthYearUseCase extends Mock implements MonthYearUseCase {}
class MockLoadFilterDataUseCase extends Mock implements LoadFilterDataUseCase {}
class MockApplyFilterDataUseCase extends Mock implements ApplyFilterDataUseCase {}
class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

void main() {
  late MockGetMonthYearUseCase mockGetMonthYearUseCase;
  late MockLoadFilterDataUseCase mockLoadFilterDataUseCase;
  late MockApplyFilterDataUseCase mockApplyFilterDataUseCase;
  late LeaderBoardBloc bloc;

  setUpAll((){
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockGetMonthYearUseCase = MockGetMonthYearUseCase();
    mockLoadFilterDataUseCase = MockLoadFilterDataUseCase();
    mockApplyFilterDataUseCase = MockApplyFilterDataUseCase();
    bloc = LeaderBoardBloc(monthYearUseCase: mockGetMonthYearUseCase,applyFilterDataUseCase: mockApplyFilterDataUseCase,loadFilterDataUseCase: mockLoadFilterDataUseCase);
  });

  final tUseCaseRequestModel = UseCaseRequestModel();
  const tServerFailureMessage = "Something went wrong";
  const tServerFailure = ServerFailure(tServerFailureMessage);
  final tException = Exception(tServerFailureMessage);

  final monthYearEntity = MonthYearEntity(
      monthYearList: [
        MonthYearResponseModel(monthyear: "Mar 2025"),
        MonthYearResponseModel(monthyear: "Feb 2025"),
      ]
  );

  final leaderBoardRecords = [
    LeaderBoardRecord(
        allIndiaRank: 1,
        rankChildren: [
          RankChild(
              srno: 1,
              fullName: "Jitendra Tiwari",
              target: 89,
              achieved: 89,
              differenceTarget: 0,
              incentiveAmount: "0",
              consistencyAmount: "0",
              reward: "0",
              location: "Lucknow, Uttarpradesh",
              reportsTo: "vishnu.kumar",
              profilePicture: "https://ops360uat.hitachi-payments.com/ops/gateway/feign-client/get-profile-picture-file/jitendra.tiwari"
          )
        ]
    )
  ];

  final applyFilterDataEntity = ApplyFilterDataEntity(
      count: 10,
      records: leaderBoardRecords
  );

  final sortList = [
    SortDataList(id: 1, sortData: CommonStrings().LeaderboardDefaultSort)
  ];

  final zoneList = [
    ZoneDataList(id: 1, zoneData: "East", userCount: 57)
  ];

  final stateList = [
    StateDtoList(id: 1, stateData: "Andhra Pradesh", userCount: 14)
  ];

  final cityList = [
    CityDataDtoList(id: 1, cityData: "Adcona Ponda", userCount: 110)
  ];

  final loadFilterDataEntity = LoadFilterDataEntity(
      sortDataList: sortList,
      zoneDataList: zoneList,
      stateDtoList: stateList,
      cityDataDtoList: cityList
  );

  test('Leaderboard Month Year Bloc - initial state of LeaderBoardState', () {
    expect(bloc.state, LeaderBoardState(monthYearStatus: BlocStatus.initial));
  });

  /// Leaderboard Month Year Test Case
  group('Leaderboard Month Year Bloc - mockGetMonthYearUseCase Tests', () {

    /// Leaderboard Month Year Success Test Case
    blocTest<LeaderBoardBloc, LeaderBoardState>(
      'Leaderboard Month Year Bloc - emits [Loading, Loaded] on successful fetch',
      build: () {
        when(() => mockGetMonthYearUseCase.call(params: any(named: 'params')))
            .thenAnswer((_) async => Right(monthYearEntity));
        return bloc;
      },
      act: (bloc) => bloc.add(MonthYearLoadEvent()),
      expect: () => [
        LeaderBoardState(monthYearStatus: BlocStatus.loading),
        LeaderBoardState(monthYearStatus: BlocStatus.success,monthYearEntity: monthYearEntity,selectedRole: 'ce', selectedSortFilter: CommonStrings().LeaderboardDefaultSort, selectedDate: "Mar 2025", monthYearSelection: "Mar 2025"),
        LeaderBoardState(monthYearStatus: BlocStatus.success,monthYearEntity: monthYearEntity,selectedRole: 'ce', selectedSortFilter: CommonStrings().LeaderboardDefaultSort, selectedDate: "Mar 2025", monthYearSelection: "Mar 2025",recordStatus: BlocStatus.loading,previousSortFilter: "Rank (High - Low)"),
      ],
      verify: (bloc) async
      {
        var res = await bloc.monthYearUseCase.call(params: tUseCaseRequestModel);
        res.fold(
                (fail) => verifyNever(() => fail.message.isNotEmpty,),
                (res) => expect(res, monthYearEntity)
        );
        verify(() => mockGetMonthYearUseCase.call(params: tUseCaseRequestModel)).called(1);
      }
    );

    /// Leaderboard Month Year Failure Test Case
    blocTest<LeaderBoardBloc, LeaderBoardState>(
      'Leaderboard Month Year Bloc - emits mockGetMonthYearUseCase on failure',
      build: () {
        when(() => mockGetMonthYearUseCase.call(params: any(named: 'params')))
            .thenAnswer((_) async => Left(tServerFailure));
        return bloc;
      },
      act: (bloc) => bloc.add(MonthYearLoadEvent()),
      expect: () => [
        LeaderBoardState(monthYearStatus: BlocStatus.loading),
        LeaderBoardState(monthYearStatus: BlocStatus.error,errorMsg: tServerFailureMessage,monthYearEntity: null),
      ],
      verify: (bloc) async
      {
        var res = await bloc.monthYearUseCase.call(params: tUseCaseRequestModel);
        res.fold(
              (fail) => expect(fail, tServerFailure),
              (res) => verifyNever(() => monthYearEntity),
        );
        verify(() => mockGetMonthYearUseCase.call(params: tUseCaseRequestModel)).called(1);
      }
    );

    /// Leaderboard Month Year Exception Test Case
    blocTest<LeaderBoardBloc, LeaderBoardState>(
        'Leaderboard Month Year Bloc - emits mockGetMonthYearUseCase on Exception',
        build: () {
          when(() => mockGetMonthYearUseCase.call(params: any(named: 'params')))
              .thenThrow((_) async => Left(tException));
          return bloc;
        },
        act: (bloc) => bloc.add(MonthYearLoadEvent()),
        expect: () => [
          LeaderBoardState(monthYearStatus: BlocStatus.loading),
        ],
        verify: (bloc) {
          verify(() => mockGetMonthYearUseCase.call(params: any(named: 'params'))).called(1);
        }
    );

    /// Leaderboard Apply Filter Data Initial State
    test('Leaderboard Apply Filter Data Bloc - initial state of LeaderBoardState', () {
      expect(bloc.state, LeaderBoardState(
          recordStatus: BlocStatus.initial,
          records: [],
          applyFilterDataEntity: null,
          monthYearSelection: "",
          selectedDate: "",
          selectedSortFilter: CommonStrings().LeaderboardDefaultSort,
          selectedRole: "ce",
          errorMsg: "",
          status: BlocStatus.initial,
          selectedStateFilter: null,
          selectedCityFilter: null,
          filterStatus: BlocStatus.initial,
          isStateSearchError: false,
          isCitySearchError: false,
          selectedZoneFilter: null,
          previousCityFilter: null,
          previousStateFilter: null,
          previousSortFilter: "",
          previousZoneFilter: null,
          pageIndex: 0,
          isLazyLoading: false,
          isMonthYearUpdate: false,
          isTabUpdate: false,
          cityFilter: null,
          stateFilter: null,
          cityStatus: BlocStatus.initial,
          loadFilterDataEntity: null,
          monthYearEntity: null,
          monthYearStatus: BlocStatus.initial,
          selectedFilterIndex: 0,
          stateStatus: BlocStatus.initial
      ));
    });

    /// Initial Apply Leaderboard Event
    blocTest<LeaderBoardBloc, LeaderBoardState>(
    'Leaderboard Apply Filter Data Bloc - emits mockApplyFilterDataUseCase [Loading, Loaded] on successful fetch',
      build: () {
        when(() => mockApplyFilterDataUseCase.call(params: any(named: 'params')))
              .thenAnswer((_) async => Right(applyFilterDataEntity));
          return bloc;
          },
      act: (bloc) => bloc.add(ApplyFilterDataEvent()),
      expect: () => [
        LeaderBoardState(recordStatus: BlocStatus.loading,selectedSortFilter: CommonStrings().LeaderboardDefaultSort, selectedRole: 'ce', previousSortFilter: CommonStrings().LeaderboardDefaultSort),
        LeaderBoardState(recordStatus: BlocStatus.success,applyFilterDataEntity: applyFilterDataEntity, records: leaderBoardRecords, selectedRole: 'ce', selectedSortFilter: CommonStrings().LeaderboardDefaultSort,previousSortFilter: CommonStrings().LeaderboardDefaultSort,previousZoneFilter: [], previousStateFilter: [], previousCityFilter: [],pageIndex: 1),
      ],
      verify: (bloc) async
      {
        var res = await bloc.applyFilterDataUseCase.call(params: tUseCaseRequestModel);
        res.fold(
                (fail) => verifyNever(() => fail.message.isNotEmpty,),
                (res) => expect(res, applyFilterDataEntity)
        );
        verify(() => mockApplyFilterDataUseCase.call(params: tUseCaseRequestModel)).called(1);
      }
    );

    /// Search Leaderboard Event
    blocTest<LeaderBoardBloc, LeaderBoardState>(
      'Leaderboard Apply Filter Data Bloc - emits mockApplyFilterDataUseCase [Loading, Loaded] on successful fetch',
      build: () {
        when(() => mockApplyFilterDataUseCase.call(params: any(named: 'params')))
            .thenAnswer((_) async => Right(applyFilterDataEntity));
        return bloc;
      },
      act: (bloc) => bloc.add(ApplyFilterDataEvent(searchTerm: "ak")),
      expect: () => [
        LeaderBoardState(recordStatus: BlocStatus.loading,selectedSortFilter: CommonStrings().LeaderboardDefaultSort, selectedRole: 'ce', previousSortFilter: CommonStrings().LeaderboardDefaultSort),
        LeaderBoardState(recordStatus: BlocStatus.success,applyFilterDataEntity: applyFilterDataEntity, records: leaderBoardRecords, selectedRole: 'ce', selectedSortFilter: CommonStrings().LeaderboardDefaultSort,previousSortFilter: CommonStrings().LeaderboardDefaultSort,previousZoneFilter: [], previousStateFilter: [], previousCityFilter: [],pageIndex: 1),
      ],
      verify: (bloc) async
      {
        var res = await bloc.applyFilterDataUseCase.call(params: tUseCaseRequestModel);
        res.fold(
                (fail) => verifyNever(() => fail.message.isNotEmpty,),
                (res) => expect(res, applyFilterDataEntity)
        );
        verify(() => mockApplyFilterDataUseCase.call(params: tUseCaseRequestModel)).called(1);
      }
    );

    /// Leaderboard Apply Filter Initial State
    test('Leaderboard Apply Filter Data Bloc - initial state of LeaderBoardState', () {
      expect(bloc.state, LeaderBoardState(
          recordStatus: BlocStatus.initial,
          records: [],
          applyFilterDataEntity: null,
          monthYearSelection: "",
          selectedDate: "",
          selectedSortFilter: CommonStrings().LeaderboardDefaultSort,
          selectedRole: "ce",
          errorMsg: "",
          status: BlocStatus.initial,
          selectedStateFilter: null,
          selectedCityFilter: null,
          filterStatus: BlocStatus.initial,
          isStateSearchError: false,
          isCitySearchError: false,
          selectedZoneFilter: null,
          previousCityFilter: null,
          previousStateFilter: null,
          previousSortFilter: "",
          previousZoneFilter: null,
          pageIndex: 0,
          isLazyLoading: false,
          isMonthYearUpdate: false,
          isTabUpdate: false,
          cityFilter: null,
          stateFilter: null,
          cityStatus: BlocStatus.initial,
          loadFilterDataEntity: null,
          monthYearEntity: null,
          monthYearStatus: BlocStatus.initial,
          selectedFilterIndex: 0,
          stateStatus: BlocStatus.initial
      ));
    });

    /// Leaderboard Apply Filter Failure Test Case
    blocTest<LeaderBoardBloc, LeaderBoardState>(
      'Leaderboard Apply Filter Data Bloc - emits mockApplyFilterDataUseCase on failure',
      build: () {
        when(() => mockApplyFilterDataUseCase.call(params: any(named: 'params')))
            .thenAnswer((_) async => Left(tServerFailure));
        return bloc;
      },
      act: (bloc) => bloc.add(ApplyFilterDataEvent()),
      expect: () => [
        LeaderBoardState(recordStatus: BlocStatus.loading,previousSortFilter: CommonStrings().LeaderboardDefaultSort,selectedSortFilter: CommonStrings().LeaderboardDefaultSort),
        LeaderBoardState(recordStatus: BlocStatus.error,previousSortFilter: CommonStrings().LeaderboardDefaultSort,errorMsg: tServerFailureMessage,selectedSortFilter: CommonStrings().LeaderboardDefaultSort),
      ],
      verify: (bloc) async
      {
        var res = await bloc.applyFilterDataUseCase.call(params: tUseCaseRequestModel);
        res.fold(
              (fail) => expect(fail, tServerFailure),
              (res) => verifyNever(() => applyFilterDataEntity),
        );
        verify(() => mockApplyFilterDataUseCase.call(params: tUseCaseRequestModel)).called(1);
      }
    );

    /// Leaderboard Exception Failure Test Case
    blocTest<LeaderBoardBloc, LeaderBoardState>(
        'Leaderboard Apply Filter Data Bloc - emits mockApplyFilterDataUseCase on failure',
        build: () {
          when(() => mockApplyFilterDataUseCase.call(params: any(named: 'params')))
              .thenThrow((_) async => Left(tException));
          return bloc;
        },
        act: (bloc) => bloc.add(ApplyFilterDataEvent()),
        expect: () => [
          LeaderBoardState(recordStatus: BlocStatus.loading,previousSortFilter: CommonStrings().LeaderboardDefaultSort,selectedSortFilter: CommonStrings().LeaderboardDefaultSort),
        ],
        verify: (bloc) {
          verify(() => mockApplyFilterDataUseCase.call(params: any(named: 'params'))).called(1);
        }
    );

    /// Leaderboard Load Filter Initial State
    test('Leaderboard Load Filter Data Bloc - initial state of LeaderBoardState', () {
      expect(bloc.state, LeaderBoardState(
          recordStatus: BlocStatus.initial,
          records: [],
          applyFilterDataEntity: null,
          monthYearSelection: "",
          selectedDate: "",
          selectedSortFilter: CommonStrings().LeaderboardDefaultSort,
          selectedRole: "ce",
          errorMsg: "",
          status: BlocStatus.initial,
          selectedStateFilter: null,
          selectedCityFilter: null,
          filterStatus: BlocStatus.initial,
          isStateSearchError: false,
          isCitySearchError: false,
          selectedZoneFilter: null,
          previousCityFilter: null,
          previousStateFilter: null,
          previousSortFilter: "",
          previousZoneFilter: null,
          pageIndex: 0,
          isLazyLoading: false,
          isMonthYearUpdate: false,
          isTabUpdate: false,
          cityFilter: null,
          stateFilter: null,
          cityStatus: BlocStatus.initial,
          loadFilterDataEntity: null,
          monthYearEntity: null,
          monthYearStatus: BlocStatus.initial,
          selectedFilterIndex: 0,
          stateStatus: BlocStatus.initial
      ));
    });

    /// Leaderboard Load Filter Success Test Case
    blocTest<LeaderBoardBloc, LeaderBoardState>(
      'Leaderboard Load Filter Data Bloc - emits mockLoadFilterDataUseCase [Loading, Loaded] on successful fetch',
      build: () {
        when(() => mockLoadFilterDataUseCase.call(params: any(named: 'params')))
            .thenAnswer((_) async => Right(loadFilterDataEntity));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none)),
      expect: () => [
        LeaderBoardState(selectedRole: "ce",selectedSortFilter: "",loadFilterDataEntity: loadFilterDataEntity,cityStatus: BlocStatus.success, stateStatus: BlocStatus.success, filterStatus: BlocStatus.success, stateFilter: stateList, cityFilter: cityList),
      ],
      verify: (bloc) async
      {
        var res = await bloc.loadFilterDataUseCase.call(params: tUseCaseRequestModel);
        res.fold(
                (fail) => verifyNever(() => fail.message.isNotEmpty,),
                (res) => expect(res, loadFilterDataEntity)
        );
        verify(() => mockLoadFilterDataUseCase.call(params: tUseCaseRequestModel)).called(1);
      }
    );

    /// Leaderboard Load Filter Initial State
    test('Leaderboard Load Filter Bloc - initial state of LeaderBoardState', () {
      expect(bloc.state, LeaderBoardState(
          recordStatus: BlocStatus.initial,
          records: [],
          applyFilterDataEntity: null,
          monthYearSelection: "",
          selectedDate: "",
          selectedSortFilter: CommonStrings().LeaderboardDefaultSort,
          selectedRole: "ce",
          errorMsg: "",
          status: BlocStatus.initial,
          selectedStateFilter: null,
          selectedCityFilter: null,
          filterStatus: BlocStatus.initial,
          isStateSearchError: false,
          isCitySearchError: false,
          selectedZoneFilter: null,
          previousCityFilter: null,
          previousStateFilter: null,
          previousSortFilter: "",
          previousZoneFilter: null,
          pageIndex: 0,
          isLazyLoading: false,
          isMonthYearUpdate: false,
          isTabUpdate: false,
          cityFilter: null,
          stateFilter: null,
          cityStatus: BlocStatus.initial,
          loadFilterDataEntity: null,
          monthYearEntity: null,
          monthYearStatus: BlocStatus.initial,
          selectedFilterIndex: 0,
          stateStatus: BlocStatus.initial
      ));
    });

    /// Leaderboard Load Filter Failure Test Case
    blocTest<LeaderBoardBloc, LeaderBoardState>(
      'Leaderboard Load Filter Data Bloc - emits mockLoadFilterDataUseCase on failure',
      build: () {
        when(() => mockLoadFilterDataUseCase.call(params: any(named: 'params')))
            .thenAnswer((_) async => Left(tServerFailure));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none)),
      expect: () => [
        // LeaderBoardState(recordStatus: BlocStatus.loading),
        LeaderBoardState(filterStatus: BlocStatus.error,errorMsg: tServerFailureMessage),
      ],
      verify: (bloc) async
      {
        var res = await bloc.loadFilterDataUseCase.call(params: tUseCaseRequestModel);
        res.fold(
              (fail) => expect(fail, tServerFailure),
              (res) => verifyNever(() => loadFilterDataEntity),
        );
        verify(() => mockLoadFilterDataUseCase.call(params: tUseCaseRequestModel)).called(1);
      }
    );

    /// Leaderboard Load Filter Exception Test Case
    blocTest<LeaderBoardBloc, LeaderBoardState>(
        'Leaderboard Load Filter Data Bloc - emits mockLoadFilterDataUseCase on Exception',
        build: () {
          when(() => mockLoadFilterDataUseCase.call(params: any(named: 'params')))
              .thenThrow((_) async => Left(tException));
          return bloc;
        },
        act: (bloc) => bloc.add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none)),
        expect: () => [
          // LeaderBoardState(recordStatus: BlocStatus.loading),
        ],
        verify: (bloc) {
          verify(() => mockLoadFilterDataUseCase.call(params: any(named: 'params'))).called(1);
        }
    );
  });

}
