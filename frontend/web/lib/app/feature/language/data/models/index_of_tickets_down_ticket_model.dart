import '../../domain/entities/index_of_tickets_down_ticket_translation.dart';

class IndexOfTicketsDownTicketModel extends IndexOfTicketsDownTicketTranslation {
  const IndexOfTicketsDownTicketModel({
    required super.week,
    required super.targetMtdLastUpdated,
    required super.currentProgress,
    required super.bankAllBanksDropDown,
    required super.months,
  });

  factory IndexOfTicketsDownTicketModel.fromJson(Map<String, dynamic> json) {
    return IndexOfTicketsDownTicketModel(
      week: json["Index-of-Tickets-down-ticket.Week"],
      targetMtdLastUpdated: json["Index-of-Tickets-down-ticket.Target-MTD-Last-updated"],
      currentProgress: json["Index-of-Tickets-down-ticket.Current-progress"],
      bankAllBanksDropDown: json["Index-of-Tickets-down-ticket.Bank-All-banks-drop-down"],
      months: json["Index-of-Tickets-down-ticket.Months"],
    );
  }
}
