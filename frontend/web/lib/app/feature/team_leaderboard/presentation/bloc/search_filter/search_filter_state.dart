part of 'search_filter_bloc.dart';

class SearchFilterState extends StateWrapper {
  final SearchFilter? searchFilter;
  const SearchFilterState({super.status = BlocStatus.initial, super.errorMsg = '', this.searchFilter});

  @override
  List<Object?> get props => [status, errorMsg, searchFilter];

  SearchFilterState copyWith({
    BlocStatus? status,
    String? errorMsg,
    SearchFilter? searchFilter,
  }) {
    return SearchFilterState(
        status: status ?? super.status, errorMsg: errorMsg ?? '', searchFilter: searchFilter ?? this.searchFilter);
  }
}
