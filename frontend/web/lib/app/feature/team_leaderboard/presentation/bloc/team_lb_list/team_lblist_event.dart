part of 'team_lblist_bloc.dart';

sealed class TeamLBListEvent extends Equatable {
  const TeamLBListEvent();
  @override
  List<Object?> get props => [];
}

class GetTeamLBListEvent extends TeamLBListEvent {
  const GetTeamLBListEvent();
}

class OnSearchEvent extends TeamLBListEvent {
  final String search;
  const OnSearchEvent({required this.search});
}
