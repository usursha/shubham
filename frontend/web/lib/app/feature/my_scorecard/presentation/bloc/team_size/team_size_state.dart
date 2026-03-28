part of 'team_size_bloc.dart';

class TeamSizeState extends StateWrapper {
  final TotalTeamMembers? totalTeamMembers;

  const TeamSizeState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.totalTeamMembers,
  });

  @override
  List<Object?> get props => [status, errorMsg, totalTeamMembers];

  TeamSizeState copyWith({BlocStatus? status, String? errorMsg, final TotalTeamMembers? totalTeamMembers}) {
    return TeamSizeState(
      status: status ?? super.status,
      errorMsg: errorMsg ?? '',
      totalTeamMembers: totalTeamMembers ?? this.totalTeamMembers,
    );
  }
}
