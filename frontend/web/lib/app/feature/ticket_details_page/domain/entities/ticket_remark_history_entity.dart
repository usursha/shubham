import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_reamrk_history_response_model.dart';

class TicketRemarkHistoryEntity extends Equatable {
  final TicketRemarkHistoryResponseModel ticketRemarkHistoryResponseModel;

  const TicketRemarkHistoryEntity(
      {required this.ticketRemarkHistoryResponseModel});

  @override
  List<Object?> get props => [ticketRemarkHistoryResponseModel];
}
