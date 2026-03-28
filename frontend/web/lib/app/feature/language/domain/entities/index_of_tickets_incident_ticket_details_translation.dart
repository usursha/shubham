import 'package:equatable/equatable.dart';

class IndexOfTicketsIncidentTicketDetailsTranslation extends Equatable {
  final String remark;
  final String ticketNoOpenDownHrs;
  final String latestEta;
  final String lastVisited;
  final String down;
  final String mtdUptimeLastUpdated;
  final String minutes;
  final String ceName;
  final String downtimeCircleGraph;
  final String hrs;
  final String open;
  final String ticketDetailsTicketId;
  final String hrsLower;
  final String owner;
  final String sec;
  final String days;

  const IndexOfTicketsIncidentTicketDetailsTranslation({
    required this.remark,
    required this.ticketNoOpenDownHrs,
    required this.latestEta,
    required this.lastVisited,
    required this.down,
    required this.mtdUptimeLastUpdated,
    required this.minutes,
    required this.ceName,
    required this.downtimeCircleGraph,
    required this.hrs,
    required this.open,
    required this.ticketDetailsTicketId,
    required this.hrsLower,
    required this.owner,
    required this.sec,
    required this.days,
  });

  @override
  List<Object?> get props => [
        remark,
        ticketNoOpenDownHrs,
        latestEta,
        lastVisited,
        down,
        mtdUptimeLastUpdated,
        minutes,
        ceName,
        downtimeCircleGraph,
        hrs,
        open,
        ticketDetailsTicketId,
        hrsLower,
        owner,
        sec,
        days,
      ];
}
