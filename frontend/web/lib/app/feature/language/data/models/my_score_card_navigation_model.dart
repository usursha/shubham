import '../../domain/entities/my_score_card_navigation_translation.dart';

class MyScoreCardNavigationModel extends MyScoreCardNavigationTranslation {
  const MyScoreCardNavigationModel({
    required super.open,
    required super.totalCost,
    required super.ticketDetailsTicketId,
    required super.status,
    required super.tat,
    required super.down,
    required super.component,
    required super.vendor,
    required super.subcallType,
    required super.pendingAt,
  });

  factory MyScoreCardNavigationModel.fromJson(Map<String, dynamic> json) {
    return MyScoreCardNavigationModel(
      open: json["My-Score-Card-Navigation.Open"],
      totalCost: json["My-Score-Card-Navigation.total-cost"],
      ticketDetailsTicketId: json["My-Score-Card-Navigation.Ticket-Details-Ticket-ID"],
      status: json["My-Score-Card-Navigation.Status"],
      tat: json["My-Score-Card-Navigation.TAT"],
      down: json["My-Score-Card-Navigation.Down"],
      component: json["My-Score-Card-Navigation.Component"],
      vendor: json["My-Score-Card-Navigation.vendor"],
      subcallType: json["My-Score-Card-Navigation.Subcall-type"],
      pendingAt: json["My-Score-Card-Navigation.pending-at"],
    );
  }
}
