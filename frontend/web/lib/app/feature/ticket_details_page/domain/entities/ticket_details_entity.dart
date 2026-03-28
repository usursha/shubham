import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_response_model.dart';

class TicketDetailsEntity extends Equatable {
  final TicketDetailsResponseModel ticketDetailsResponseModel;

  const TicketDetailsEntity({required this.ticketDetailsResponseModel});

  @override
  List<Object?> get props => [ticketDetailsResponseModel];
}
