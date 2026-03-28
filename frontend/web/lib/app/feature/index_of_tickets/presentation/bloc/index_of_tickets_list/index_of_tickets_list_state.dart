part of 'index_of_tickets_list_bloc.dart';

class IndexOfTicketsListState extends StateWrapper {
  final IndexOfTicketsListEntity? indexOfTicketsListEntity;
  final IndexOfTicketsSearchSuggestionEntity?
      indexOfTicketsSearchSuggestionEntity;
  final List<GroupedTicket>? openTicketList;
  final List<GroupedTicket>? closeTicketList;
  final int openTicketCount;
  final int closeTicketCount;
  final int openTicketPageNumber;
  final int closeTicketPageNumber;
  final bool isLazyLoading;
  final BlocStatus searchStatus;

  const IndexOfTicketsListState({
    super.status = BlocStatus.initial,
    this.searchStatus = BlocStatus.initial,
    super.errorMsg = '',
    this.indexOfTicketsListEntity,
    this.indexOfTicketsSearchSuggestionEntity,
    this.openTicketCount = 0,
    this.closeTicketCount = 0,
    this.openTicketPageNumber = 1,
    this.closeTicketPageNumber = 1,
    this.openTicketList = const [],
    this.closeTicketList = const [],
    this.isLazyLoading = false,
  });

  @override
  List<Object?> get props => [
        status,
        errorMsg,
        searchStatus,
        indexOfTicketsListEntity,
        openTicketPageNumber,
        closeTicketPageNumber,
        indexOfTicketsSearchSuggestionEntity,
        isLazyLoading,
        openTicketList,
        closeTicketList,
        openTicketCount,
        closeTicketCount,
      ];

  IndexOfTicketsListState copyWith({
    BlocStatus? status,
    BlocStatus? searchStatus,
    String? errorMsg,
    int? openTicketPageNumber,
    int? closeTicketPageNumber,
    int? openTicketCount,
    int? closeTicketCount,
    bool? isLazyLoading,
    List<GroupedTicket>? openTicketList,
    List<GroupedTicket>? closeTicketList,
    IndexOfTicketsListEntity? indexOfTicketsListEntity,
    IndexOfTicketsSearchSuggestionEntity? indexOfTicketsSearchSuggestionEntity,
  }) {
    return IndexOfTicketsListState(
      status: status ?? super.status,
      searchStatus: searchStatus ?? this.searchStatus,
      errorMsg: errorMsg ?? '',
      isLazyLoading: isLazyLoading ?? false,
      openTicketPageNumber: openTicketPageNumber ?? this.openTicketPageNumber,
      closeTicketPageNumber:
          closeTicketPageNumber ?? this.closeTicketPageNumber,
      openTicketCount: openTicketCount ?? this.openTicketCount,
      closeTicketCount: closeTicketCount ?? this.closeTicketCount,
      openTicketList: openTicketList ?? this.openTicketList,
      closeTicketList: closeTicketList ?? this.closeTicketList,
      indexOfTicketsSearchSuggestionEntity:
          indexOfTicketsSearchSuggestionEntity ??
              this.indexOfTicketsSearchSuggestionEntity,
      indexOfTicketsListEntity:
          indexOfTicketsListEntity ?? this.indexOfTicketsListEntity,
    );
  }
}
