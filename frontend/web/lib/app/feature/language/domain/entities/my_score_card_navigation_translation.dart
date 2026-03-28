import 'package:equatable/equatable.dart';

class MyScoreCardNavigationTranslation extends Equatable {
  final String open;
  final String totalCost;
  final String ticketDetailsTicketId;
  final String status;
  final String tat;
  final String down;
  final String component;
  final String vendor;
  final String subcallType;
  final String pendingAt;

  const MyScoreCardNavigationTranslation({
    required this.open,
    required this.totalCost,
    required this.ticketDetailsTicketId,
    required this.status,
    required this.tat,
    required this.down,
    required this.component,
    required this.vendor,
    required this.subcallType,
    required this.pendingAt,
  });

  @override
  List<Object?> get props => [
        open,
        totalCost,
        ticketDetailsTicketId,
        status,
        tat,
        down,
        component,
        vendor,
        subcallType,
        pendingAt,
      ];
}
