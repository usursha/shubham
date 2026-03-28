import 'package:equatable/equatable.dart';

class IndexOfTicketsIncidentTicketTranslation extends Equatable {
  final String remark;
  final String ticketNoOpenDownHrs;
  final String ce;
  final String latestEta;
  final String atmId;
  final String lastVisited;
  final String down;
  final String mtdUptimeLastUpdated;
  final String minutes;
  final String ceName;
  final String owner;
  final String downtimeCircleGraph;
  final String hrs;
  final String open;
  final String ticketDetailsTicketId;
  final String vendor;
  final String hrsLower;
  final String ownerLower;
  final String sec;
  final String days;
  final String ticketNumber;

  const IndexOfTicketsIncidentTicketTranslation({
    required this.remark,
    required this.ticketNoOpenDownHrs,
    required this.ce,
    required this.latestEta,
    required this.atmId,
    required this.lastVisited,
    required this.down,
    required this.mtdUptimeLastUpdated,
    required this.minutes,
    required this.ceName,
    required this.owner,
    required this.downtimeCircleGraph,
    required this.hrs,
    required this.open,
    required this.ticketDetailsTicketId,
    required this.vendor,
    required this.hrsLower,
    required this.ownerLower,
    required this.sec,
    required this.days,
    required this.ticketNumber,
  });

  @override
  List<Object?> get props => [
        remark,
        ticketNoOpenDownHrs,
        ce,
        latestEta,
        atmId,
        lastVisited,
        down,
        mtdUptimeLastUpdated,
        minutes,
        ceName,
        owner,
        downtimeCircleGraph,
        hrs,
        open,
        ticketDetailsTicketId,
        vendor,
        hrsLower,
        ownerLower,
        sec,
        days,
        ticketNumber,
      ];
}
