part of 'ticket_history_list_bloc.dart';

sealed class TicketHistoryListEvent extends Equatable {
  const TicketHistoryListEvent();

  @override
  List<Object?> get props => [];
}

class LoadTicketHistoryList extends TicketHistoryListEvent {
  final String? searchTerms;
  const LoadTicketHistoryList({required this.searchTerms});
}

class AppendTicketHistoryList extends TicketHistoryListEvent {
  final String? searchTerms;
  const AppendTicketHistoryList({required this.searchTerms});
}

class LoadTicketHistorySearch extends TicketHistoryListEvent {
  const LoadTicketHistorySearch();
}
