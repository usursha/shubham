part of 'scorecard_filter_bloc.dart';

class ScorecardFilterState extends StateWrapper {
  final ScoreCardFilter? scoreCardFilter;
  // final RangeValues? rangeValues;
  final TextEditingController startController;
  final TextEditingController endController;

  const ScorecardFilterState(
      {super.status = BlocStatus.initial,
      super.errorMsg = '',
      this.scoreCardFilter,
      // this.rangeValues,
      required this.startController,
      required this.endController});

  @override
  List<Object?> get props => [status, errorMsg, scoreCardFilter];

  ScorecardFilterState copyWith({
    BlocStatus? status,
    String? errorMsg,
    ScoreCardFilter? scoreCardFilter,
    RangeValues? rangeValues,
    TextEditingController? startController,
    TextEditingController? endController,
  }) {
    return ScorecardFilterState(
      status: status ?? super.status,
      errorMsg: errorMsg ?? '',
      scoreCardFilter: scoreCardFilter ?? this.scoreCardFilter,
      // rangeValues: rangeValues ?? this.rangeValues,
      startController: startController ?? this.startController,
      endController: endController ?? this.endController,
    );
  }
}
