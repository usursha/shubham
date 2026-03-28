import '../../domain/entities/index_of_tickets_incident_ticket_translation.dart';

class IndexOfTicketsIncidentTicketModel
    extends IndexOfTicketsIncidentTicketTranslation {
  const IndexOfTicketsIncidentTicketModel({
    required super.remark,
    required super.ticketNoOpenDownHrs,
    required super.ce,
    required super.latestEta,
    required super.atmId,
    required super.lastVisited,
    required super.down,
    required super.mtdUptimeLastUpdated,
    required super.minutes,
    required super.ceName,
    required super.owner,
    required super.downtimeCircleGraph,
    required super.hrs,
    required super.open,
    required super.ticketDetailsTicketId,
    required super.vendor,
    required super.hrsLower,
    required super.ownerLower,
    required super.sec,
    required super.days,
    required super.ticketNumber,
  });

  factory IndexOfTicketsIncidentTicketModel.fromJson(
      Map<String, dynamic> json) {
    return IndexOfTicketsIncidentTicketModel(
      remark: json["Index-of-Tickets-Incident-ticket-Ticket-details.remark"],
      ticketNoOpenDownHrs: json[
          "Index-of-Tickets-Incident-ticket-Ticket-details.Ticket-no-open-down-hrs"],
      ce: json["Index-of-Tickets-Incident-ticket.CE"],
      latestEta:
          json["Index-of-Tickets-Incident-ticket-Ticket-details.Latest-ETA"],
      atmId: json["Index-of-Tickets-Incident-ticket.ATM-ID"],
      lastVisited:
          json["Index-of-Tickets-Incident-ticket-Ticket-details.Last-Visited"],
      down: json["Index-of-Tickets-Incident-ticket-Ticket-details.Down"],
      mtdUptimeLastUpdated: json[
          "Index-of-Tickets-Incident-ticket-Ticket-details.MTD-Uptime-Last-updated"],
      minutes: json["Index-of-Tickets-Incident-ticket-Ticket-details.Minutes"],
      ceName: json["Index-of-Tickets-Incident-ticket-Ticket-details.CE-name-"],
      owner: json["Index-of-Tickets-Incident-ticket.Owner"],
      downtimeCircleGraph: json[
          "Index-of-Tickets-Incident-ticket-Ticket-details.Downtime-circle-graph"],
      hrs: json["Index-of-Tickets-Incident-ticket-Ticket-details.Hrs"],
      open: json["Index-of-Tickets-Incident-ticket-Ticket-details.Open"],
      ticketDetailsTicketId: json[
          "Index-of-Tickets-Incident-ticket-Ticket-details.Ticket-Details-Ticket-ID"],
      vendor: json["Index-of-Tickets-Incident-ticket.Vendor"],
      hrsLower: json["Index-of-Tickets-Incident-ticket-Ticket-details.hrs"],
      ownerLower: json["Index-of-Tickets-Incident-ticket-Ticket-details.owner"],
      sec: json["Index-of-Tickets-Incident-ticket-Ticket-details.Sec"],
      days: json["Index-of-Tickets-Incident-ticket-Ticket-details.Days"],
      ticketNumber: json["Index-of-Tickets-Incident-ticket.Ticket-Number"],
    );
  }
}
