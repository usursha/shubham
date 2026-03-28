part of 'index_of_atm_bloc.dart';

sealed class IndexOfAtmEvent extends Equatable {
  const IndexOfAtmEvent();
  @override
  List<Object?> get props => [];
}

class GetIndexOfATMListEvent extends IndexOfAtmEvent {
  const GetIndexOfATMListEvent();
}

class GetIndexOfATMFilterDataEvent extends IndexOfAtmEvent {
  const GetIndexOfATMFilterDataEvent();
}

class SelectFilterEvent extends IndexOfAtmEvent {
  final IOAFilterVars selectedFilterVars;
  const SelectFilterEvent(this.selectedFilterVars);
}

class GetSearchDataEvent extends IndexOfAtmEvent {
  const GetSearchDataEvent();
}

class UpdatePageSizeEvent extends IndexOfAtmEvent {
  final int pageSize;
  const UpdatePageSizeEvent(this.pageSize);
}

class PageChangeEvent extends IndexOfAtmEvent {
  final int pageIndex;
  const PageChangeEvent(this.pageIndex);
}
