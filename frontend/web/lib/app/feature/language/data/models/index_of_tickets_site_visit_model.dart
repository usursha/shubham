import '../../domain/entities/index_of_tickets_site_visit_translation.dart';

class IndexOfTicketsSiteVisitModel extends IndexOfTicketsSiteVisitTranslation {
  const IndexOfTicketsSiteVisitModel({
    required super.ticketAging,
    required super.atmid,
    required super.ticketDateWise,
    required super.category,
    required super.status,
    required super.address,
    required super.filterSort,
    required super.subCallType,
    required super.remark,
    required super.latestEta,
    required super.subcalltype,
    required super.applyAndClearOption,
    required super.owner,
    required super.ceName,
    required super.vendor,
    required super.ticketType,
    required super.ticketNumberOpenDownTime,
  });

  factory IndexOfTicketsSiteVisitModel.fromJson(Map<String, dynamic> json) {
    return IndexOfTicketsSiteVisitModel(
      ticketAging: json["Index-of-Tickets-Site-Visit.Ticket-aging"],
      atmid: json["Index-of-Tickets-Site-Visit.atmid"],
      ticketDateWise: json["Index-of-Tickets-Site-Visit.Ticket-date-wise"],
      category: json["Index-of-Tickets-Site-Visit.Category"],
      status: json["Index-of-Tickets-Site-Visit.Status"],
      address: json["Index-of-Tickets-Site-Visit.address"],
      filterSort: json["Index-of-Tickets-Site-Visit.Filter-Sort"],
      subCallType: json["Index-of-Tickets-Site-Visit.Sub-call-type"],
      remark: json["Index-of-Tickets-Site-Visit.Remark"],
      latestEta: json["Index-of-Tickets-Site-Visit.Latest-ETA"],
      subcalltype: json["Index-of-Tickets-Site-Visit.Subcalltype"],
      applyAndClearOption:
          json["Index-of-Tickets-Site-Visit.apply-and-clear-option"],
      owner: json["Index-of-Tickets-Site-Visit.Owner"],
      ceName: json["Index-of-Tickets-Site-Visit.CE-name"],
      vendor: json["Index-of-Tickets-Site-Visit.Vendor"],
      ticketType: json["Index-of-Tickets-Site-Visit.Ticket-type"],
      ticketNumberOpenDownTime:
          json["Index-of-Tickets-Site-Visit.Ticket-number-open-down-time"],
    );
  }
}
