import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_history_page/data/models/ticket_history_response_model.dart';

class TicketHistoryEntity extends Equatable {
  final int totalCount;
  final List<GroupedTicketHistory> groupedTicketHistory;

  const TicketHistoryEntity(
      {required this.totalCount, required this.groupedTicketHistory});

  @override
  List<Object?> get props => [totalCount, groupedTicketHistory];
}
