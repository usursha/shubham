import 'dart:convert';

import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ops360/app/feature/leader_board/data/models/filter_data_response.dart';
import 'package:ops360/app/feature/leader_board/data/models/leader_board_response.dart';
import 'package:ops360/app/feature/leader_board/data/models/month_model.dart';
import 'package:ops360/app/feature/leader_board/data/models/search_items_response.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/leader_board_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/month_list_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/entities/search_item_entity.dart';
import 'package:ops360/app/feature/leader_board/domain/use_cases/leader_board_usecase.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_bloc.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_data_state.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_event.dart';

/*
LeaderBoardDataUseCase leaderBoardUc;
  MonthListUseCase monthListUseCase;
  SearchItemDataUseCase searchItemDataUseCase;
  FilterDataUseCase filterDataUseCase;
  DownloadDataUseCase downloadDataUseCase;
 */

class MockGetLeaderBoardDataUseCase extends Mock implements LeaderBoardDataUseCase {}

class MockGetMonthListUseCase extends Mock implements MonthListUseCase {}

class MockGetSearchItemDataUseCase extends Mock implements SearchItemDataUseCase {}

class MockGetFilterDataUseCase extends Mock implements FilterDataUseCase {}

class MockGetDownloadDataUseCase extends Mock implements DownloadDataUseCase {}

class MockGetDownloadCsvDataUseCase extends Mock implements DownloadCsvDataUseCase {}

class MockUseCaseRequestModel extends Mock implements UseCaseRequestModel {}

void main() {
  late MockGetLeaderBoardDataUseCase mockGetLeaderBoard;
  late MockGetMonthListUseCase mockGetMonthListUseCase;
  late MockGetSearchItemDataUseCase mockGetSearchItemDataUseCase;
  late MockGetFilterDataUseCase mockGetFilterDataUseCase;
  late MockGetDownloadDataUseCase mockGetDownloadDataUseCase;
  late MockGetDownloadCsvDataUseCase mockGetDownloadCsvDataUseCase;
  late LeaderBoardBloc bloc;

  setUpAll(() {
    registerFallbackValue(MockUseCaseRequestModel());
  });

  setUp(() {
    mockGetLeaderBoard = MockGetLeaderBoardDataUseCase();
    mockGetMonthListUseCase = MockGetMonthListUseCase();
    mockGetSearchItemDataUseCase = MockGetSearchItemDataUseCase();
    mockGetFilterDataUseCase = MockGetFilterDataUseCase();
    mockGetDownloadDataUseCase = MockGetDownloadDataUseCase();
    mockGetDownloadCsvDataUseCase = MockGetDownloadCsvDataUseCase();
    bloc = LeaderBoardBloc(
        monthListUseCase: mockGetMonthListUseCase,
        leaderBoardUc: mockGetLeaderBoard,
        searchItemDataUseCase: mockGetSearchItemDataUseCase,
        downloadDataUseCase: mockGetDownloadDataUseCase,
        downloadCsvDataUseCase: mockGetDownloadCsvDataUseCase,
        filterDataUseCase: mockGetFilterDataUseCase);
  });

  final tMonthListEntity = MonthListEntity(
    monthModelList: [
      MonthModel(srno: 1, displayMonth: "January"),
      MonthModel(srno: 2, displayMonth: "February"),
    ],
  );

  final tSearchItemEntity = SearchItemEntity(
    searchItemDataList: [
      SearchItemsResponse(fullName: "Item 1"),
      SearchItemsResponse(fullName: "Item 2"),
      SearchItemsResponse(fullName: "Item 3"),
    ],
  );

  List<LeaderBoardInnerResponse> children = [
    LeaderBoardInnerResponse(
      srno: 1,
      fullName: "John Doe",
      loginId: "john.doe@example.com",
      target: 100,
      achieved: 90,
      differenceTarget: 10,
      incentiveAmount: "1000",
      consistencyAmount: "500",
      reward: "Gold",
      location: "New York",
      profileLocation: "USA",
      reportsTo: "Manager A",
      nationalHead: "Head A",
      zonalHead: "Zonal Head A",
      stateHead: "State Head A",
      channelManager: "Channel Manager A",
      profilePic: "url_to_profile_pic",
    ),
    LeaderBoardInnerResponse(
      srno: 2,
      fullName: "Jane Smith",
      loginId: "jane.smith@example.com",
      target: 100,
      achieved: 95,
      differenceTarget: 5,
      incentiveAmount: "800",
      consistencyAmount: "400",
      reward: "Silver",
      location: "Los Angeles",
      profileLocation: "USA",
      reportsTo: "Manager B",
      nationalHead: "Head B",
      zonalHead: "Zonal Head B",
      stateHead: "State Head B",
      channelManager: "Channel Manager B",
      profilePic: "url_to_profile_pic",
    ),
  ];

  // Sample data for LeaderBoardListdatum
  List<LeaderBoardListdatum> leaderBoardList = [
    LeaderBoardListdatum(
      allIndiaRank: 1,
      children: children,
    ),
  ];

  // Create an instance of LeaderBoardResponse
  LeaderBoardResponse leaderBoardResponse = LeaderBoardResponse(
    totalcounts: 1,
    filterdata: leaderBoardList,
  );

  // Create an instance of LeaderBoardEntity
  LeaderBoardEntity tLeaderBoardEntity = LeaderBoardEntity(
    totalCount: leaderBoardResponse.totalcounts ?? 0, // Use 0 if totalcounts is null
    leaderBoardDataList: leaderBoardResponse.filterdata,
  );

  // var res = monthModelFromJson(jsonEncode(tMonthYearListJson));
  // MonthListEntity data = MonthListEntity(monthModelList: tMonthListEntity);

  test('initial state is LeaderBoardState.initial', () {
    expect(
        bloc.state, LeaderBoardState(startController: TextEditingController(), endController: TextEditingController()));
  });

  //LeaderBoardState().props.clear();

  blocTest<LeaderBoardBloc, LeaderBoardState>(
    'emits [loading, success] when month list is fetched successfully',
    build: () {
      when(() => mockGetMonthListUseCase.call(params: any(named: 'params')))
          .thenAnswer((_) async => Right(tMonthListEntity));

      when(() => mockGetLeaderBoard.call(params: any(named: 'params')))
          .thenAnswer((_) async => Right(tLeaderBoardEntity));

      when(() => mockGetSearchItemDataUseCase.call(params: any(named: 'params')))
          .thenAnswer((_) async => Right(tSearchItemEntity));
      // bloc.emit(LeaderBoardState());
      return bloc;
    },
    act: (bloc) {
      return bloc.add(MonthListEvent());
    },
    expect: () => [
      //bloc.emit(LeaderBoardState()),
      // LeaderBoardState(
      //   monthListStatus: BlocStatus.success,
      //   leaderBoardDataStatus: BlocStatus.initial,
      //   monthListEntity: tMonthListEntity,
      //   selectedMonth: tMonthListEntity.monthModelList[0].displayMonth,
      // ),
      // LeaderBoardState(searchItemStatus: BlocStatus.success, searchItemEntity: tSearchItemEntity),
      // LeaderBoardState(
      //     leaderBoardDataStatus: BlocStatus.success,
      //     recordStatus: BlocStatus.success,
      //     leaderBoardEntity: tLeaderBoardEntity,
      //     children: tLeaderBoardEntity.leaderBoardDataList,
      //     pageIndex: 10,
      //     previousSortFilter: "",
      //     previousZoneFilter: [CityListElement(id: "",name: "sachin")],
      //     previousStateFilter: [CityListElement(id: "",name: "sachin")],
      //     previousCityFilter: [CityListElement(id: "",name: "sachin")]
      // ),

      // First state: month list loading state
      LeaderBoardState(
          monthListStatus: BlocStatus.loading,
          startController: TextEditingController(),
          endController: TextEditingController()),
      // Second state: month list success state, with month data set

      LeaderBoardState(
        startController: TextEditingController(),
        endController: TextEditingController(),
        monthListStatus: BlocStatus.success,
        leaderBoardDataStatus: BlocStatus.initial,
        monthListEntity: tMonthListEntity,
        selectedMonth: tMonthListEntity.monthModelList[0].displayMonth,
      ),
      // Third state: leader board data loading state during fetching after month list success

      LeaderBoardState(
        searchItemStatus: BlocStatus.loading,
        leaderBoardDataStatus: BlocStatus.initial,
        monthListStatus: BlocStatus.success,
        // recordStatus: BlocStatus.success,
        monthListEntity: tMonthListEntity,
        selectedMonth: tMonthListEntity.monthModelList[0].displayMonth,
        startController: TextEditingController(), endController: TextEditingController(),
      ),

      LeaderBoardState(
          startController: TextEditingController(),
          endController: TextEditingController(),
          searchItemStatus: BlocStatus.success,
          monthListStatus: BlocStatus.success,
          selectedMonth: "January",
          selectedSortFilter: "Rank (High to Low)",
          leaderBoardDataStatus: BlocStatus.loading,
          monthListEntity: tMonthListEntity),
      // Third state: leader board data loading state during fetching after month list success
      LeaderBoardState(
        startController: TextEditingController(),
        endController: TextEditingController(),
        leaderBoardDataStatus: BlocStatus.initial,
      ),
      // Fourth state: leader board data success with data and related properties set
      LeaderBoardState(
        startController: TextEditingController(),
        endController: TextEditingController(),
        leaderBoardDataStatus: BlocStatus.success,
        recordStatus: BlocStatus.success,
        leaderBoardEntity: tLeaderBoardEntity,
        children: tLeaderBoardEntity.leaderBoardDataList,
        pageIndex: 0,
        previousSortFilter: "",
        previousZoneFilter: [],
        previousStateFilter: [],
        previousCityFilter: [],
      ),
    ],
  );

  // blocTest<LeaderBoardBloc, LeaderBoardState>(
  //   'emits [Loading, Error] on failure',
  //   build: () {
  //     when(() => mockGetLeaderBoard.call(params: any(named: 'params')))
  //         .thenAnswer((_) async => const Left(ServerFailure("Error")));
  //     return bloc;
  //   },
  //   act: (bloc) => bloc.add(MonthListEvent()),
  //   expect: () => [
  //     // First state: loading
  //     const LeaderBoardState(monthListStatus: BlocStatus.loading),
  //     // Second state: error
  //     const LeaderBoardState(
  //       monthListStatus: BlocStatus.error, // Set to error if this is the context
  //       leaderBoardDataStatus: BlocStatus.initial, // Set to error for leader board data
  //       errorMsg: "Try Again Later", // Use the error message from the failure
  //       monthListEntity: null, // Assuming no month list entity on error
  //     ),
  //   ],
  // );
}
