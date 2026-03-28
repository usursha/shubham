part of 'scorecard_filter_bloc.dart';

sealed class ScorecardFilterEvent extends Equatable {
  const ScorecardFilterEvent();

  @override
  List<Object?> get props => [];
}

class GetFilterItemsEvent extends ScorecardFilterEvent {
  const GetFilterItemsEvent();
}
