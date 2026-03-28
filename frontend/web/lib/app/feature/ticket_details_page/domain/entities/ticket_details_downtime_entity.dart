import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_down_time_response_model.dart';

class TicketDetailsDowntimeEntity extends Equatable {
  final TicketDetailsDownTimeResponseModel ticketDetailsDownTimeResponseModel;

  const TicketDetailsDowntimeEntity(
      {required this.ticketDetailsDownTimeResponseModel});

  @override
  List<Object?> get props => [ticketDetailsDownTimeResponseModel];
}
