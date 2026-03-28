part of 'team_lb_filter_bloc.dart';

sealed class TeamLbFilterEvent extends Equatable {
  const TeamLbFilterEvent();

  @override
  List<Object?> get props => [];
}

class GetTeamLBFilterItemsEvent extends TeamLbFilterEvent {
  const GetTeamLBFilterItemsEvent();
}
