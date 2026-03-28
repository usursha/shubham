import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/index_of_tickets/data/models/index_of_tickets_list_response_model.dart';

class IndexOfTicketsListEntity extends Equatable {
  final int? totalCount;
  final List<GroupedTicket>? groupedTickets;

  const IndexOfTicketsListEntity(
      {required this.totalCount, required this.groupedTickets});

  @override
  List<Object?> get props => [totalCount, groupedTickets];
}
