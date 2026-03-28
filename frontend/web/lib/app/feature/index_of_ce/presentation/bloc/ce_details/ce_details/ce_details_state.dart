part of 'ce_details_bloc.dart';

class IndexOfCEDetailsState extends StateWrapper {
  final BlocStatus filterStatus;
  final BlocStatus searchStatus;
  final BlocStatus ceSummaryStatus;

  final CEATMFilterSelection filterSelection;
  final IndexOfAtmFilterModel? filters;
  final CeDetaillsAtmListModel? atmList;
  final List<String> atmSearchData;

  final CESummary? ceSummary;

  const IndexOfCEDetailsState({
    this.filterStatus = BlocStatus.initial,
    this.searchStatus = BlocStatus.initial,
    super.status = BlocStatus.initial,
    this.ceSummaryStatus = BlocStatus.initial,
    this.filterSelection = const CEATMFilterSelection(),
    this.filters,
    this.atmList,
    this.atmSearchData = const [],
    super.errorMsg,
    this.ceSummary,
  });

  IndexOfCEDetailsState copyWith({
    BlocStatus? filterStatus,
    BlocStatus? searchStatus,
    BlocStatus? status,
    BlocStatus? ceSummaryStatus,
    CEATMFilterSelection? filterSelection,
    IndexOfAtmFilterModel? filters,
    CeDetaillsAtmListModel? atmList,
    List<String>? atmSearchData,
    String? errorMsg,
    CESummary? ceSummary,
  }) {
    return IndexOfCEDetailsState(
      filterStatus: filterStatus ?? this.filterStatus,
      searchStatus: searchStatus ?? this.searchStatus,
      ceSummaryStatus: ceSummaryStatus ?? this.ceSummaryStatus,
      filterSelection: filterSelection ?? this.filterSelection,
      filters: filters ?? this.filters,
      atmList: atmList ?? this.atmList,
      atmSearchData: atmSearchData ?? this.atmSearchData,
      status: status ?? super.status,
      errorMsg: errorMsg ?? super.errorMsg,
      ceSummary: ceSummary ?? this.ceSummary,
    );
  }

  @override
  List<Object?> get props => [
        filterStatus,
        searchStatus,
        ceSummaryStatus,
        filterSelection,
        filters,
        atmList,
        atmSearchData,
        ceSummary,
      ];
}
