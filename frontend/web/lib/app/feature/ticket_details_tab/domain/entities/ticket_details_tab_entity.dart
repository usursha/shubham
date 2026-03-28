import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';

class TicketDetailsTabEntity extends Equatable {
  final NTicketHistoryResponseModel nTicketHistoryResponseModel;

  const TicketDetailsTabEntity({required this.nTicketHistoryResponseModel});

  @override
  List<Object?> get props => [nTicketHistoryResponseModel];
}
