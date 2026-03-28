part of 'scorecard_list_bloc.dart';

class ScorecardListState extends StateWrapper {
  final List<UserIncentive>? userIncentiveList;
  final RangeValues? rangeValues;

  const ScorecardListState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.userIncentiveList,
    this.rangeValues
  });

  @override
  List<Object?> get props => [status, errorMsg, userIncentiveList,rangeValues];

  ScorecardListState copyWith(
      {BlocStatus? status,
      String? errorMsg,
        RangeValues? rangeValues,
      List<UserIncentive>? userIncentiveList}) {
    return ScorecardListState(
      status: status ?? super.status,
      errorMsg: errorMsg ?? '',
      userIncentiveList: userIncentiveList ?? this.userIncentiveList,
      rangeValues: rangeValues ?? this.rangeValues,
    );
  }
}
