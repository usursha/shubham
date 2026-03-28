part of 'ticket_history_list_bloc.dart';

class TicketHistoryListState extends StateWrapper {
  final TicketHistoryEntity? ticketHistoryEntity;
  final IndexOfTicketsSearchSuggestionEntity?
      indexOfTicketsSearchSuggestionEntity;
  final List<GroupedTicketHistory>? ticketList;
  final int pageNumber;
  final bool isLazyLoading;
  final BlocStatus searchStatus;

  const TicketHistoryListState({
    super.status = BlocStatus.initial,
    this.searchStatus = BlocStatus.initial,
    super.errorMsg = '',
    this.ticketList,
    this.ticketHistoryEntity,
    this.indexOfTicketsSearchSuggestionEntity,
    this.pageNumber = 1,
    this.isLazyLoading = false,
  });

  @override
  List<Object?> get props => [
        status,
        searchStatus,
        indexOfTicketsSearchSuggestionEntity,
        errorMsg,
        ticketList,
        pageNumber,
        isLazyLoading,
        ticketHistoryEntity
      ];

  TicketHistoryListState copyWith(
      {BlocStatus? status,
      BlocStatus? searchStatus,
      String? errorMsg,
      int? pageNumber,
      bool? isLazyLoading,
      TicketHistoryEntity? ticketHistoryEntity,
      IndexOfTicketsSearchSuggestionEntity?
          indexOfTicketsSearchSuggestionEntity,
      List<GroupedTicketHistory>? ticketList}) {
    return TicketHistoryListState(
      status: status ?? super.status,
      searchStatus: searchStatus ?? this.searchStatus,
      errorMsg: errorMsg ?? '',
      pageNumber: pageNumber ?? this.pageNumber,
      isLazyLoading: isLazyLoading ?? this.isLazyLoading,
      ticketHistoryEntity: ticketHistoryEntity ?? this.ticketHistoryEntity,
      ticketList: ticketList ?? this.ticketList,
      indexOfTicketsSearchSuggestionEntity:
          indexOfTicketsSearchSuggestionEntity ??
              this.indexOfTicketsSearchSuggestionEntity,
    );
  }
}
