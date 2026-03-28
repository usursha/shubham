import '../../domain/entities/index_of_tickets_incident_ticket_details_translation.dart';

class IndexOfTicketsIncidentTicketDetailsModel extends IndexOfTicketsIncidentTicketDetailsTranslation {
  const IndexOfTicketsIncidentTicketDetailsModel({
    required super.remark,
    required super.ticketNoOpenDownHrs,
    required super.latestEta,
    required super.lastVisited,
    required super.down,
    required super.mtdUptimeLastUpdated,
    required super.minutes,
    required super.ceName,
    required super.downtimeCircleGraph,
    required super.hrs,
    required super.open,
    required super.ticketDetailsTicketId,
    required super.hrsLower,
    required super.owner,
    required super.sec,
    required super.days,
  });

  factory IndexOfTicketsIncidentTicketDetailsModel.fromJson(Map<String, dynamic> json) {
    return IndexOfTicketsIncidentTicketDetailsModel(
      remark: json["Index-of-Tickets-Incident-ticket-Ticket-details.remark"],
      ticketNoOpenDownHrs: json["Index-of-Tickets-Incident-ticket-Ticket-details.Ticket-no-open-down-hrs"],
      latestEta: json["Index-of-Tickets-Incident-ticket-Ticket-details.Latest-ETA"],
      lastVisited: json["Index-of-Tickets-Incident-ticket-Ticket-details.Last-Visited"],
      down: json["Index-of-Tickets-Incident-ticket-Ticket-details.Down"],
      mtdUptimeLastUpdated: json["Index-of-Tickets-Incident-ticket-Ticket-details.MTD-Uptime-Last-updated"],
      minutes: json["Index-of-Tickets-Incident-ticket-Ticket-details.Minutes"],
      ceName: json["Index-of-Tickets-Incident-ticket-Ticket-details.CE-name-"],
      downtimeCircleGraph: json["Index-of-Tickets-Incident-ticket-Ticket-details.Downtime-circle-graph"],
      hrs: json["Index-of-Tickets-Incident-ticket-Ticket-details.Hrs"],
      open: json["Index-of-Tickets-Incident-ticket-Ticket-details.Open"],
      ticketDetailsTicketId: json["Index-of-Tickets-Incident-ticket-Ticket-details.Ticket-Details-Ticket-ID"],
      hrsLower: json["Index-of-Tickets-Incident-ticket-Ticket-details.hrs"],
      owner: json["Index-of-Tickets-Incident-ticket-Ticket-details.owner"],
      sec: json["Index-of-Tickets-Incident-ticket-Ticket-details.Sec"],
      days: json["Index-of-Tickets-Incident-ticket-Ticket-details.Days"],
    );
  }
}
