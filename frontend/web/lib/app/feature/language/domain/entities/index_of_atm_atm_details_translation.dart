import 'package:equatable/equatable.dart';

class IndexOFATMATMDetailsTranslation extends Equatable {
  final String galleryBank;
  final String ticketsUptimeStatus;
  final String ticketsMTDUptime;
  final String machinestatus;
  final String galleryTicketAging;
  final String galleryGrade;
  final String gallerySort;
  final String detailsGrade;
  final String galleryUptimeTrend;
  final String address;
  final String galleryOwner;
  final String openTicket;
  final String galleryMTDTxnPerformance;
  final String detailsBank;
  final String galleryStatus;
  final String atmId;
  final String galleryFilter;

  const IndexOFATMATMDetailsTranslation({
    required this.galleryBank,
    required this.ticketsUptimeStatus,
    required this.ticketsMTDUptime,
    required this.machinestatus,
    required this.galleryTicketAging,
    required this.galleryGrade,
    required this.gallerySort,
    required this.detailsGrade,
    required this.galleryUptimeTrend,
    required this.address,
    required this.galleryOwner,
    required this.openTicket,
    required this.galleryMTDTxnPerformance,
    required this.detailsBank,
    required this.galleryStatus,
    required this.atmId,
    required this.galleryFilter,
  });

  @override
  List<Object?> get props => [
        galleryBank,
        ticketsUptimeStatus,
        ticketsMTDUptime,
        machinestatus,
        galleryTicketAging,
        galleryGrade,
        gallerySort,
        detailsGrade,
        galleryUptimeTrend,
        address,
        galleryOwner,
        openTicket,
        galleryMTDTxnPerformance,
        detailsBank,
        galleryStatus,
        atmId,
        galleryFilter,
      ];
}
