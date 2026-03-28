
import 'package:ceworkflow/app/core/enums/leaderboard_filter_enum.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:equatable/equatable.dart';

class LeaderBoardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MonthYearLoadEvent extends LeaderBoardEvent {
  MonthYearLoadEvent();
}

class RoleTabChangeEvent extends LeaderBoardEvent {
  final String role;
  RoleTabChangeEvent({required this.role});
}

class FilterTabChangeEvent extends LeaderBoardEvent {
  final int selectedFilterIndex;
  FilterTabChangeEvent({required this.selectedFilterIndex});
}
class MonthYearDropdownSelectionEvent extends LeaderBoardEvent {
  final String selectedDate;
  MonthYearDropdownSelectionEvent({required this.selectedDate});
}

class DateDropdownChangeEvent extends LeaderBoardEvent {
  final String selectedDate;
  DateDropdownChangeEvent({required this.selectedDate});
}

class LoadFilterDataEvent extends LeaderBoardEvent {
  final LeaderboardFilterEnum leaderboardFilterEnum;
  LoadFilterDataEvent({required this.leaderboardFilterEnum});
}

class FilterSortChangeEvent extends LeaderBoardEvent {
  final String selectedSortFilter;
  FilterSortChangeEvent({required this.selectedSortFilter});
}

class ZoneFilterChangeEvent extends LeaderBoardEvent {
  final bool action;
  final ZoneDataList? value;
  ZoneFilterChangeEvent({required this.action, required this.value});
}

class StateFilterChangeEvent extends LeaderBoardEvent {
  final StateDtoList? value;
  final bool action;
  StateFilterChangeEvent({required this.value, required this.action});
}

class StateSearchOnChangeEvent extends LeaderBoardEvent {
  final String searchTerm;
  StateSearchOnChangeEvent({required this.searchTerm});
}

class CityFilterChangeEvent extends LeaderBoardEvent {
  final CityDataDtoList? value;
  final bool action;
  CityFilterChangeEvent({required this.value, required this.action});
}

class CitySearchOnChangeEvent extends LeaderBoardEvent {
  final String searchTerm;
  CitySearchOnChangeEvent({required this.searchTerm});
}

class ApplyFilterDataEvent extends LeaderBoardEvent {
  final String searchTerm;
  ApplyFilterDataEvent({this.searchTerm = ""});
}

class AppendLazyLoaderDataEvent extends LeaderBoardEvent {
  final String searchTerm;
  AppendLazyLoaderDataEvent({this.searchTerm = ""});
}

class ClearFilterEvent extends LeaderBoardEvent {
  ClearFilterEvent();
}
class CancelFilterEvent extends LeaderBoardEvent {
  CancelFilterEvent();
}
class MonthBottomSheetToggleEvent extends LeaderBoardEvent {
  MonthBottomSheetToggleEvent();
}
class MonthClearEvent extends LeaderBoardEvent {
  MonthClearEvent();
}
class FilterSelectedItemCountEvent extends LeaderBoardEvent {
  FilterSelectedItemCountEvent();
}
