part of 'scorecard_list_bloc.dart';

sealed class ScorecardListEvent extends Equatable {
  const ScorecardListEvent();

  @override
  List<Object?> get props => [];
}

class GetListEvent extends ScorecardListEvent {
  const GetListEvent();
}


class RangeOnChangeEvent extends ScorecardListEvent {
  final RangeValues rangeValues;
  const RangeOnChangeEvent({required this.rangeValues});
}
