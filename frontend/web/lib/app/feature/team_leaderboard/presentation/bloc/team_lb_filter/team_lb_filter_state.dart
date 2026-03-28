part of 'team_lb_filter_bloc.dart';

class TeamLBFilterState extends StateWrapper {
  final TeamLbFilter? teamLBFilter;
  final TextEditingController startController;
  final TextEditingController endController;
  const TeamLBFilterState(
      {super.status = BlocStatus.initial,
      super.errorMsg = '',
      this.teamLBFilter,
      required this.startController,
      required this.endController});

  @override
  List<Object?> get props => [status, errorMsg, teamLBFilter, startController, endController];

  TeamLBFilterState copyWith({
    BlocStatus? status,
    String? errorMsg,
    TeamLbFilter? teamLBFilter,
    TextEditingController? startController,
    TextEditingController? endController,
  }) {
    return TeamLBFilterState(
      status: status ?? super.status,
      errorMsg: errorMsg ?? '',
      teamLBFilter: teamLBFilter ?? this.teamLBFilter,
      startController: startController ?? this.startController,
      endController: endController ?? this.endController,
    );
  }
}
