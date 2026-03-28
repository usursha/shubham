import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';

class RecentTicketEntity extends Equatable {
  final RecentTicketsResponseModel recentTicketsResponseModel;

  const RecentTicketEntity({required this.recentTicketsResponseModel});

  @override
  List<Object?> get props => [recentTicketsResponseModel];
}
