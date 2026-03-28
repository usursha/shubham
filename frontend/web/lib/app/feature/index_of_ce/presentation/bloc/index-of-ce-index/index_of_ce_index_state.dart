part of 'index_of_ce_index_bloc.dart';

class IndexOfCEIndexState extends StateWrapper {
  final BlocStatus filterStatus;
  final BlocStatus searchStatus;
  final BlocStatus txnDateTimeStatus;
  final IndexOfCEIndexResponse? data;
  final List<String> searchList;
  final CEIndexFilterSelection filterSelection;
  final String? txnLastUpdateTime;
  final IndexOfCEFilters filters;

  const IndexOfCEIndexState({
    super.status = BlocStatus.initial,
    this.filterStatus = BlocStatus.initial,
    this.searchStatus = BlocStatus.initial,
    this.txnDateTimeStatus = BlocStatus.initial,
    this.data,
    this.searchList = const [],
    super.errorMsg,
    this.filterSelection = const CEIndexFilterSelection(),
    this.txnLastUpdateTime,
    this.filters = const IndexOfCEFilters(),
  });

  IndexOfCEIndexState copyWith({
    BlocStatus? status,
    String? errorMsg,
    BlocStatus? filterStatus,
    BlocStatus? searchStatus,
    BlocStatus? txnDateTimeStatus,
    IndexOfCEIndexResponse? data,
    List<String>? searchList,
    CEIndexFilterSelection? filterSelection,
    String? txnLastUpdateTime,
    IndexOfCEFilters? filters,
  }) {
    return IndexOfCEIndexState(
      status: status ?? this.status,
      errorMsg: this.errorMsg,
      filterStatus: filterStatus ?? this.filterStatus,
      searchStatus: searchStatus ?? this.searchStatus,
      txnDateTimeStatus: txnDateTimeStatus ?? this.txnDateTimeStatus,
      data: data ?? this.data,
      searchList: searchList ?? this.searchList,
      filterSelection: filterSelection ?? this.filterSelection,
      txnLastUpdateTime: txnLastUpdateTime ?? this.txnLastUpdateTime,
      filters: filters ?? this.filters,
    );
  }

  @override
  List<Object?> get props => [
        status,
        errorMsg,
        filterStatus,
        searchStatus,
        data,
        searchList,
        filterSelection,
        txnLastUpdateTime,
        filters,
      ];
}
