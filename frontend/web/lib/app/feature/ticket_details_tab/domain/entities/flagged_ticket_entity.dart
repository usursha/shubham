import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/flagged_ticket_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';

class FlaggedTicketEntity extends Equatable {
  final FlaggedTicketResponseModel flaggedTicketResponseModel;

  const FlaggedTicketEntity({required this.flaggedTicketResponseModel});

  @override
  List<Object?> get props => [flaggedTicketResponseModel];
}
