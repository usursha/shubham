part of 'index_of_ce_index_bloc.dart';

sealed class IndexOfCeIndexEvents extends Equatable {
  const IndexOfCeIndexEvents();
  @override
  List<Object?> get props => [];
}

class GetCES extends IndexOfCeIndexEvents {
  const GetCES();
}

class GetTransactionLastUpdatedDateTime extends IndexOfCeIndexEvents {
  const GetTransactionLastUpdatedDateTime();
}

class GetIndexOfCEsSearchData extends IndexOfCeIndexEvents {
  const GetIndexOfCEsSearchData();
}

class UpdateFilterSelection extends IndexOfCeIndexEvents {
  final CEIndexFilterSelection selection;
  const UpdateFilterSelection(this.selection);
}


class GetFilters extends IndexOfCeIndexEvents {
  const GetFilters();
}
