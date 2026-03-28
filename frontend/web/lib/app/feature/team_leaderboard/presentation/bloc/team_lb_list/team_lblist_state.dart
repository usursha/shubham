part of 'team_lblist_bloc.dart';

class TeamLBListState extends StateWrapper {
  final List<TeamLBList> teamLBList;
  final List<TeamLBList> searchedList;
  const TeamLBListState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.teamLBList = const [],
    this.searchedList = const [],
  });

  @override
  List<Object?> get props => [status, errorMsg, teamLBList, searchedList];

  TeamLBListState copyWith({
    BlocStatus? status,
    String? errorMsg,
    List<TeamLBList>? teamLBList,
    List<TeamLBList>? searchedList,
  }) {
    return TeamLBListState(
        status: status ?? super.status,
        errorMsg: errorMsg ?? '',
        teamLBList: teamLBList ?? this.teamLBList,
        searchedList: searchedList ?? this.searchedList);
  }
}
