part of 'search_filter_bloc.dart';

sealed class SearchFilterEvent extends Equatable {
  const SearchFilterEvent();

  @override
  List<Object?> get props => [];
}

class GetSearchFilterItemsEvent extends SearchFilterEvent {
  const GetSearchFilterItemsEvent();
}
