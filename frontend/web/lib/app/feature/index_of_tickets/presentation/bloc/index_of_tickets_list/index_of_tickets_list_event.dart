part of 'index_of_tickets_list_bloc.dart';

sealed class IndexOfTicketsListEvent extends Equatable {
  const IndexOfTicketsListEvent();

  @override
  List<Object?> get props => [];
}

class LoadIndexOfTicketList extends IndexOfTicketsListEvent {
  final String? searchTerms;
  final bool isOpenTicket;
  const LoadIndexOfTicketList(
      {required this.searchTerms, required this.isOpenTicket});
}

class AppendIndexOfTicketList extends IndexOfTicketsListEvent {
  final String? searchTerms;
  final bool isOpenTicket;
  const AppendIndexOfTicketList(
      {required this.searchTerms, required this.isOpenTicket});
}

class LoadSearchSuggestionEvent extends IndexOfTicketsListEvent {
  final bool isOpenTicket;
  const LoadSearchSuggestionEvent({required this.isOpenTicket});
}
