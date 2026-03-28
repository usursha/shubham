import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_allocation_response_model.dart';

class TicketDetailsAllocationEntity extends Equatable {
  final List<TicketAllocation> ticketAllocation;

  const TicketDetailsAllocationEntity({required this.ticketAllocation});

  @override
  List<Object?> get props => [ticketAllocation];
}
