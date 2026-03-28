import 'package:ops360/app/feature/language/domain/entities/index_of_atm_atm_details_translation.dart';

class IndexOfATMATMDetailsTranslationModel
    extends IndexOFATMATMDetailsTranslation {
  const IndexOfATMATMDetailsTranslationModel({
    required super.galleryBank,
    required super.ticketsUptimeStatus,
    required super.ticketsMTDUptime,
    required super.machinestatus,
    required super.galleryTicketAging,
    required super.galleryGrade,
    required super.gallerySort,
    required super.detailsGrade,
    required super.galleryUptimeTrend,
    required super.address,
    required super.galleryOwner,
    required super.openTicket,
    required super.galleryMTDTxnPerformance,
    required super.detailsBank,
    required super.galleryStatus,
    required super.atmId,
    required super.galleryFilter,
  });

  factory IndexOfATMATMDetailsTranslationModel.fromJson(
      Map<String, dynamic> json) {
    return IndexOfATMATMDetailsTranslationModel(
      galleryBank: json['Index-of-ATM-ATM-details-Gallery.Bank'] ?? '',
      ticketsUptimeStatus:
          json['Index-of-ATM-ATM-details-Tickets.Uptime-status'] ?? '',
      ticketsMTDUptime:
          json['Index-of-ATM-ATM-details-Tickets.MTD-Uptime'] ?? '',
      machinestatus: json['Index-of-ATM-ATM-details.Machinestatus'] ?? '',
      galleryTicketAging:
          json['Index-of-ATM-ATM-details-Gallery.Ticket-aging'] ?? '',
      galleryGrade: json['Index-of-ATM-ATM-details-Gallery.Grade'] ?? '',
      gallerySort: json['Index-of-ATM-ATM-details-Gallery.Sort'] ?? '',
      detailsGrade: json['Index-of-ATM-ATM-details.Grade'] ?? '',
      galleryUptimeTrend:
          json['Index-of-ATM-ATM-details-Gallery.Uptime-trend'] ?? '',
      address: json['Index-of-ATM-ATM-details.Address'] ?? '',
      galleryOwner: json['Index-of-ATM-ATM-details-Gallery.Owner'] ?? '',
      openTicket: json['Index-of-ATM-ATM-details.Open-ticket'] ?? '',
      galleryMTDTxnPerformance:
          json['Index-of-ATM-ATM-details-Gallery.MTD-Txn-performance'] ?? '',
      detailsBank: json['Index-of-ATM-ATM-details.Bank'] ?? '',
      galleryStatus: json['Index-of-ATM-ATM-details-Gallery.Status'] ?? '',
      atmId: json['Index-of-ATM-ATM-details.ATM-ID'] ?? '',
      galleryFilter: json['Index-of-ATM-ATM-details-Gallery.Filter'] ?? '',
    );
  }
}
