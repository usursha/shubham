import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/dashbboard/data/models/tickets_data_response.dart';

import '../../data/models/mtd_uptime_response.dart';

class TicketRaisedEntity extends Equatable{
  final TicketsDataResponse ticketDataResponse;


  const TicketRaisedEntity({required this.ticketDataResponse});


  @override
  List<Object?> get props => [ticketDataResponse];

}