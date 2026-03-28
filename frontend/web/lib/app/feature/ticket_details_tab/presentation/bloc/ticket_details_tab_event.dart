import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';

class TicketDetailsTabEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTicketHistory extends TicketDetailsTabEvent {
  LoadTicketHistory();
}

class LoadRecentTicketsEvent extends TicketDetailsTabEvent {
  LoadRecentTicketsEvent();
}

class ListGridToggleEvent extends TicketDetailsTabEvent {
  final bool isGrid;
  ListGridToggleEvent({required this.isGrid});
}

class TicketHistoryTabEvent extends TicketDetailsTabEvent {
  final String tabName;
  TicketHistoryTabEvent({required this.tabName});
}

class RecentTicketTabEvent extends TicketDetailsTabEvent {
  final String tabName;
  RecentTicketTabEvent({required this.tabName});
}

class TicketHistorySearch extends TicketDetailsTabEvent {
  final String searchTerm;
  TicketHistorySearch({required this.searchTerm});
}

class SortEnableEvent extends TicketDetailsTabEvent {
  final bool isSortEnable;
  SortEnableEvent({required this.isSortEnable});
}

class SortAscEvent extends TicketDetailsTabEvent {
  final bool isSortAsc;
  final List<TicketHistoryData> data;
  SortAscEvent({required this.isSortAsc, required this.data});
}

class UpdateFlagEvent extends TicketDetailsTabEvent {
  final int isFlagged;
  final String ticketNo;
  UpdateFlagEvent({required this.isFlagged, required this.ticketNo});
}

class UpdateCEName extends TicketDetailsTabEvent {
  UpdateCEName();
}
