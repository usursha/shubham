part of 'index_of_atm_bloc.dart';

class IndexOfAtmState extends StateWrapper {
  final BlocStatus filterStatus;
  final BlocStatus searchStatus;
  final IOAFilterVars filterVars;
  final IndexOfAtmListModel? IOAPaginatedList;
  final IndexOfAtmFilterModel? filterModel;
  final List<String> searchList;
  final int currentPage;
  final int perPageRecords;
  final TextEditingController searchController;

  const IndexOfAtmState({
    super.status = BlocStatus.initial,
    this.filterStatus = BlocStatus.initial,
    this.searchStatus = BlocStatus.initial,
    required this.filterVars,
    super.errorMsg = '',
    this.IOAPaginatedList,
    this.searchList = const [],
    this.filterModel,
    this.currentPage = 1,
    this.perPageRecords = 10,
    required this.searchController,
  });

  @override
  List<Object?> get props => [
        status,
        filterStatus,
        searchStatus,
        filterVars,
        errorMsg,
        IOAPaginatedList,
        searchList,
        filterModel,
        currentPage,
        perPageRecords,
        searchController,
      ];

  IndexOfAtmState copyWith({
    BlocStatus? status,
    BlocStatus? filterStatus,
    BlocStatus? searchStatus,
    IOAFilterVars? filterVars,
    String? errorMsg,
    IndexOfAtmListModel? atmList,
    List<String>? searchList,
    IndexOfAtmFilterModel? filterModel,
    int? currentPage,
    int? perPageRecords,
    TextEditingController? searchController,
  }) {
    return IndexOfAtmState(
      status: status ?? super.status,
      filterStatus: filterStatus ?? this.filterStatus,
      searchStatus: searchStatus ?? this.searchStatus,
      filterVars: filterVars ?? this.filterVars,
      errorMsg: errorMsg ?? '',
      IOAPaginatedList: atmList ?? this.IOAPaginatedList,
      searchList: searchList ?? this.searchList,
      filterModel: filterModel ?? this.filterModel,
      currentPage: currentPage ?? this.currentPage,
      perPageRecords: perPageRecords ?? this.perPageRecords,
      searchController: searchController ?? this.searchController,
    );
  }
}
