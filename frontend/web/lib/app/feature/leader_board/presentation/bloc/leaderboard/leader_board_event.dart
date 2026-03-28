import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../data/models/filter_data_response.dart';
import '../../widgets/leader_board_filter_enum.dart';

class LeaderBoardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MonthListEvent extends LeaderBoardEvent {
  MonthListEvent();
}

class LeaderBoardDataEvent extends LeaderBoardEvent {
  final String? searchParameter;

  LeaderBoardDataEvent({this.searchParameter});
}

class RoleChangeEvent extends LeaderBoardEvent {
  int? slidingIndex = 0;

  RoleChangeEvent({this.slidingIndex});
}

class MonthChangeEvent extends LeaderBoardEvent {
  String? selectedMonth;

  MonthChangeEvent({this.selectedMonth});
}

class SearchItemEvent extends LeaderBoardEvent {
  SearchItemEvent();
}

class LoadFilterDataEvent extends LeaderBoardEvent {
  LeaderboardFilterEnum? leaderboardFilterEnum;

  LoadFilterDataEvent({required this.leaderboardFilterEnum});
}

class SearchedItemEvent extends LeaderBoardEvent {
  String? searchItem;

  SearchedItemEvent({required this.searchItem});
}

class FilterTabChangeEvent extends LeaderBoardEvent {
  int? selectedFilterIndex;

  FilterTabChangeEvent({required this.selectedFilterIndex});
}

class IsValidFilterEvent extends LeaderBoardEvent {
  final bool isValid;

  IsValidFilterEvent({required this.isValid});
}

class SelectedRangeChangeEvent extends LeaderBoardEvent {
  RangeValues? selectedFilterTab;

  SelectedRangeChangeEvent({required this.selectedFilterTab});
}

class SelectedSortIdChangeEvent extends LeaderBoardEvent {
  String? selectedSortId;

  SelectedSortIdChangeEvent({required this.selectedSortId});
}

class ZoneFilterChangeEvent extends LeaderBoardEvent {
  List<CityListElement>? selectedZones;

  ZoneFilterChangeEvent({required this.selectedZones});
}

class StateSearchOnChangeEvent extends LeaderBoardEvent {
  final String searchTerm;

  StateSearchOnChangeEvent({required this.searchTerm});
}

class StateFilterChangeEvent extends LeaderBoardEvent {
  final List<CityListElement> selectedStates;

  StateFilterChangeEvent({required this.selectedStates});
}

class CityFilterChangeEvent extends LeaderBoardEvent {
  final List<CityListElement> selectedCity;

  CityFilterChangeEvent({required this.selectedCity});
}

class CitySearchOnChangeEvent extends LeaderBoardEvent {
  final String searchTerm;

  CitySearchOnChangeEvent({required this.searchTerm});
}

class CancelFilterEvent extends LeaderBoardEvent {
  CancelFilterEvent();
}

class DownloadFileEvent extends LeaderBoardEvent {
  DownloadFileEvent();
}

class AppendLazyLoaderDataEvent extends LeaderBoardEvent {
  final String searchTerm;

  AppendLazyLoaderDataEvent({this.searchTerm = ""});
}

class ClearFilterEvent extends LeaderBoardEvent {
  ClearFilterEvent();
}

class FlatIconButtonStatusEvent extends LeaderBoardEvent {
  bool? isFlatIcon;
  FlatIconButtonStatusEvent({required this.isFlatIcon});
}

class AddFlatIconButtonStatusEvent extends LeaderBoardEvent {
  bool? isFlatIcon;
  AddFlatIconButtonStatusEvent({required this.isFlatIcon});
}

class DownloadCsvFileEvent extends LeaderBoardEvent {
  DownloadCsvFileEvent();
}

class FilterCountEvent extends LeaderBoardEvent {
  // RangeValues? rangeValues;
  // int? filterCount;
  FilterCountEvent();
}
