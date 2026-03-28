part of 'team_size_bloc.dart';

sealed class TeamSizeEvent extends Equatable {
  const TeamSizeEvent();

  @override
  List<Object?> get props => [];
}

class GetTotalTeamMembersEvent extends TeamSizeEvent {
  const GetTotalTeamMembersEvent();
}
